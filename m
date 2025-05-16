From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd dependency cycles should be able to cause a build failure
Date: Fri, 16 May 2025 18:35:28 +0000
Message-ID: <360426.c2887426828@nixpkgs.nixlore.dev>
In-Reply-To: <360426@nixpkgs.nixlore.dev>
References: <360426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/360426#issuecomment-2887426828
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@linnnus Thanks for digging into this, that's a lot of information there!

My first thought right now is; we could just force coloured output on the verify command and then essentially grep for the ANSI escape sequence for "red" output.
That'd be more or less what *systemd-analyze* does anyway by that description, just more high-level (in a bad way), and despite being more fragile it would at least work for this specific instance (i.e. potentially yield less false-negatives).
It'd be interesting to know how many false positives that would give and – technically – if we were to introduce this as an optional feature (as has happened with e.g. the shellcheck linter) we could gather some feedback from actual real-world systems and see if that'd be viable.

I would absolutely welcome a better idea, obviously, but if systemd itself only checks for the log level, then checking for the colour on our end wouldn't be *that* much worse (still worse, obviously).

It'd be interesting to know why the bold red text of *systemd-analyze* isn't being regarded as ≥`LOG_WARN` though.

With that in mind I've fumbled together some code that would do exactly that, however like you'd expect there's More™.
There's [a funny little hardcoded path in systemd](https://github.com/systemd/systemd/blob/7c087d802fa7ed68c7eb88b5b69bbdd6b93a86ae/src/libsystemd/sd-path/sd-path.c#L204-L206) which always points to `/run` and which *systemd-analyze* **insists** on using as far as I can tell.
Unless I'm mistaken we're not able to create arbitrary paths in a *stdenv* sandbox (please *please* correct me on that), which means this only really works with some additional sandboxing.

So, there's [a branch to test for cycles](https://github.com/benaryorg/nixpkgs/tree/systemd-cycle-detection) (and whatever else may fail) which you can run using the reproducer above (the one below has the URl of the branch and the corresponding option set already).

Nix flake to test the PoC
Running this should fail the build by default.
```bash
nix run --impure --print-build-logs -v --show-trace .#nixosConfigurations.test.config.system.build.vm
```
```nix
# flake.nix
{
  inputs.nixpkgs.url = "github:benaryorg/nixpkgs/systemd-cycle-detection";

  outputs =
    { nixpkgs, ... }:
    {
      nixosConfigurations.test = nixpkgs.lib.nixosSystem
      {
        system = builtins.currentSystem;
        modules =
        [
          "${nixpkgs}/nixos/modules/virtualisation/build-vm.nix"
          ({ pkgs, ... }:
          {
            # improve build caching for the PoC
            documentation.nixos.enable = false;
            # in case you want to actually look around in the VM
            services.getty.autologinUser = "root";

            # turn on the verification of the PoC
            systemd.verifyDefaultTarget = true;

            # create a dependency cycle on purpose
            systemd.services =
              let
                service = dependency:
                {
                  wantedBy = [ "multi-user.target" ];
                  before = [ "multi-user.target" ];
                  wants = [ "${dependency}.service" ];
                  after = [ "${dependency}.service" ];
                  serviceConfig =
                  {
                    Type = "oneshot";
                    RemainAfterExit = true;
                    DynamicUser = true;
                    ExecStart = "${pkgs.coreutils}/bin/true";
                  };
                };
              in
                {
                  a = service "b";
                  b = service "c";
                  c = service "a";
                };
          })
        ];
      };
    };
}
```
I am not sure whether this is the kind of check we want given it's dubious quality though.
Some kind of feedback from y'all would be appreciated.
If this is "enough" I can open a PR and we can merge it as disabled by default (after the current release cycle) to get this out for 25.11, until then we should have enough feedback to figure out whether we can enable it by default or whether it needs changes or get scrapped entirely (at least using this approach).

---

*Edit*: of course this needs some cleaning up, starting with an assertion on non-sandboxed builds (which likely can't run bubblewrap), or using something other than bubblewrap. As said, I just fumbled this together ^^"

---

*Edit 2*: [throwing this at my NixOS 24.11 infra](https://hydra.cloud.bsocat.net/eval/117799) I can see it [universally failing](https://hydra.cloud.bsocat.net/build/308835/nixlog/1) due to this:
```text
systemd-journald-audit.socket: Unit has no Listen setting (ListenStream=, ListenDatagram=, ListenFIFO=, ...). Refusing.
```
Not sure whether that's valid.?
Since [*systemd-journald-audit.socket* is an upstream unit](https://github.com/NixOS/nixpkgs/blob/481362d93dc5037c02967aa4ad7769d9aa4c0948/nixos/modules/system/boot/systemd/initrd.nix#L69) I guess we could fix this on our side, but I'm generally confused why upstream units don't verify.
Either way it seems to at least work in general.
