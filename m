From: "bolives-hax" <bolives-hax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dyalog: isolates (parallel forEach and co) appear to be broken
Date: Sat, 01 Jun 2024 14:26:02 +0000
Message-ID: <316439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/316439
X-GitHub-Login: bolives-hax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Isolates parallelEach doesn't work

### Steps To Reproduce
Steps to reproduce the behavior:
run nix develop with
```nix
        devShells.default = with pkgs; mkShell rec {
          buildInputs = [
            (unfreePkgs.dyalog.override {
              acceptLicense = true;
            })
          ];
```
then run: dyalog
then in the dyalog repl type

```apl
)load isolate
⎕DL isolate.llEach (1 2 3)
```



### Expected behavior
⎕DL isolate.llEach (1 2 3) returning
```apl
1.00383 2.003841 3.004522
```
like its the case when using the .deb on lets say a debian host

### Additional context

strace log reveals a lot of lines like
```
clock_nanosleep(CLOCK_REALTIME, 0, {tv_sec=0, tv_nsec=10000000}, NULL) = 0
.... (hundreds of times)
clock_nanosleep(CLOCK_REALTIME, 0, {tv_sec=0, tv_nsec=10000000}, NULL) = 0

```
which does not happen on a debian host when I install dyalog 19 via dpkg -i

I have also tested this on a debian host that has nix installed and installed dyalog via nix instead of dpkg
but I run into the same issue making me believe there is something wrong with the drv

### Notify maintainers


@TomaSajt
@markus1189 

### Metadata

system: "x86_64-linux", multi-user?: yes, version: nix-env (Nix) 2.18.2, nixpkgs: /etc/channels/nixpkgs

(I ran it against the current (1 hour ago) nixpkgs master/unstable branches) as in I pulled these 2 about 1 hour ago

---
GitHub: https://github.com/NixOS/nixpkgs/issues/316439
