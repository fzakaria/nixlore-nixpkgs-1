From: "ParetoOptimalDev" <ParetoOptimalDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: obs-vkcapture
Date: Wed, 16 Oct 2024 16:01:04 +0000
Message-ID: <349078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/349078
X-GitHub-Login: ParetoOptimalDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build *obs-vkcapture* such as with:
```
(pkgs.wrapOBS {
  plugins = with pkgs.obs-studio-plugins; [
    wlrobs
    obs-gstreamer
    obs-pipewire-audio-capture
    obs-vaapi
    obs-vkcapture
  ];
})
```
### Build log
```
unordered-containers-i686-linux> [10 of 10] Linking dist/build/unordered-containers-tests/unordered-containers-tests
unordered-containers-i686-linux> Running phase: checkPhase
unordered-containers-i686-linux> Running 1 test suites...
unordered-containers-i686-linux> Test suite unordered-containers-tests: RUNNING...
unordered-containers-i686-linux> All
unordered-containers-i686-linux>   Properties
unordered-containers-i686-linux>     Data.HashMap.Lazy
unordered-containers-i686-linux>       instances
unordered-containers-i686-linux>         Eq
unordered-containers-i686-linux>           ==:                              OK
unordered-containers-i686-linux>             +++ OK, passed 100 tests.
unordered-containers-i686-linux>           /=:                              OK
unordered-containers-i686-linux>             +++ OK, passed 100 tests.
unordered-containers-i686-linux>         Ord
unordered-containers-i686-linux>           compare reflexive:               OK
unordered-containers-i686-linux>             +++ OK, passed 100 tests.
unordered-containers-i686-linux>           compare transitive:              OK (0.01s)
unordered-containers-i686-linux>             +++ OK, passed 100 tests.
unordered-containers-i686-linux>           compare antisymmetric:           OK
unordered-containers-i686-linux>             +++ OK, passed 100 tests.
unordered-containers-i686-linux>           Ord => Eq:                       OK
unordered-containers-i686-linux>             +++ OK, passed 100 tests.
┏━ Dependency Graph:
┃                                           ┌─ ⏸ quickcheck-instances-0.3.30-i686-linux waiting for 1 ⏵
┃                                        ┌─ ⏸ indexed-traversable-instances-0.1.2-i686-linux
┃                                     ┌─ ⏸ semialign-1.3.1-i686-linux
┃                                     ├─ ⏵ unordered-containers-0.2.20-i686-linux (checkPhase) ⏱ 58s
┃                                  ┌─ ⏸ aeson-2.1.2.1-i686-linux
┃                               ┌─ ⏸ ShellCheck-0.10.0-i686-linux
┃                            ┌─ ⏸ pg_config-i686-linux
┃                         ┌─ ⏸ postgresql-16.4-i686-linux
┃                      ┌─ ⏸ qtbase-5.15.15-i686-linux
┃                   ┌─ ⏸ wrap-qt5-apps-hook-i686-linux
┃                ┌─ ⏸ extra-cmake-modules-5.116.0-i686-linux
┃             ┌─ ⏸ obs-vkcapture-1.5.1-i686-linux
┃          ┌─ ⏸ obs-vkcapture-1.5.1
┃       ┌─ ⏸ wrapped-obs-studio-30.2.3
┃    ┌─ ⏸ system-path
┃ ┌─ ⏸ etc
```
### Additional context

Root cause seemed to me to be #349053, however @K900 on matrix said:
```
  K900​It's failing because it depends on extra-cmake-modules 
  K900​Which feels wrong 
  K900​And it's not even the right extra-cmake-modules 
```
### Notify maintainers

@AtilaSaraiva @PedroHLC

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/349078
