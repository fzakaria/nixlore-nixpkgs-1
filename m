From: "c0d3m0nky" <c0d3m0nky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/networkd-dispatcher: Tailscale UDP GRO rule not being applied correctly
Date: Thu, 29 May 2025 06:40:55 +0000
Message-ID: <411980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/411980
X-GitHub-Login: c0d3m0nky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

I applied the config laid out in the wiki [Optimize the performance of subnet routers and exit nodes](https://wiki.nixos.org/wiki/Tailscale)  which does match what Tailscale recommends in [Linux optimizations for subnet routers and exit nodes](https://tailscale.com/kb/1320/performance-best-practices#linux-optimizations-for-subnet-routers-and-exit-nodes) but it's not resolving the issue for Tailscale

My apologies if this is purely a documentation issue that I'm not seeing and I have filed this in the wrong place

### Steps to reproduce

1. Setup tailscale as an exit node with advertised routes
2. run ```tailscale up```
3. Get warning "Warning: UDP GRO forwarding is suboptimally configured on enp1s0, UDP forwarding throughput capability will increase with a configuration change."
4. Apply config
```Nix
let
  interface = "enp1s0";
in 
{

  services = {
    networkd-dispatcher = {
      enable = true;
      rules."50-tailscale" = {
        onState = ["routable"];
        script = ''
          ${lib.getExe ethtool pkgs.ethtool} -K ${interface} rx-udp-gro-forwarding on rx-gro-list off
        '';
      };
    };
  };
  
  environment.systemPackages = with pkgs; [
    ethtool
    networkd-dispatcher
  ];

}
```
5. ```nixos-rebuild --switch --use-remote-sudo```
6. reboot
7. run ```tailscale up```


### Expected behaviour

No more warning about UDP GRO from tailscale

### Screenshots

_No response_

### Relevant log output

```console
Warning: UDP GRO forwarding is suboptimally configured on enp1s0, UDP forwarding throughput capability will increase with a configuration change.
See https://tailscale.com/s/ethtool-config-udp-gro
```

### Additional context

If I manually run ```sudo ethtool -K enp1s0 rx-udp-gro-forwarding on rx-gro-list off``` it does work, but doesn't survive a reboot as would be expected

### System metadata

this path will be fetched (0.02 MiB download, 0.06 MiB unpacked):
  /nix/store/nivcx63drxqzm6pic6vm2wbkxl368w83-stdenv-linux
copying path '/nix/store/nivcx63drxqzm6pic6vm2wbkxl368w83-stdenv-linux' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.30, NixOS, 25.05 (Warbler), 25.05.802674.7848cd8c982f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `"nixos-25.05"`
 - nixpkgs: `/nix/store/pj4qhajliasbp86sfbi4rhh4dk7fzjc9-nixos-25.05/nixos`

### Notify maintainers

@onny 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/411980
