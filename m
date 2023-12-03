From: "antifuchs" <antifuchs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Possible to improve error messages from nixos containers?
Date: Sun, 03 Dec 2023 14:19:20 +0000
Message-ID: <271875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271875
X-GitHub-Login: antifuchs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When a nixos container (from [`containers.<name>`](https://search.nixos.org/options?channel=23.11&show=containers&from=0&size=50&sort=relevance&type=packages&query=containers)) encounters an evaluation failure (e.g. a failed assert), it's pretty much impossible to tell the failure apart from an evaluation failure on the "host".

It would be nice if those errors carried any information about the container in which they happened, or that they happened inside a containerized nixos configuration in the first place.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Make a containerized nixos configuration that encounters an assertion failure. https://gist.github.com/antifuchs/4a900f98c773d2e5acf213b8e5f3b9e9 has a flake.nix that exhibits the error
2. Run `nix flake check`
3. Observe the error message:
  ```console
:;    nix flake check
warning: Git tree '/Users/asf/Mess/Mess/container-repro-flake' is dirty
trace: warning: system.stateVersion is not set, defaulting to 23.11. Read why this matters on https://nixos.org/manual/nixos/stable/options.html#opt-system.stateVersion.
trace: warning: system.stateVersion is not set, defaulting to 23.11. Read why this matters on https://nixos.org/manual/nixos/stable/options.html#opt-system.stateVersion.
error:
       … while checking flake output 'nixosConfigurations'

         at /nix/store/rpjdsq8h4bkkvylpf65nmx12pf7vh9i6-source/flake.nix:5:5:

            4|   outputs = {nixpkgs, ...}: {
            5|     nixosConfigurations.containerRepro = nixpkgs.lib.nixosSystem {
             |     ^
            6|       system = "x86_64-linux";

       … while checking the NixOS configuration 'nixosConfigurations.containerRepro'

         at /nix/store/rpjdsq8h4bkkvylpf65nmx12pf7vh9i6-source/flake.nix:5:5:

            4|   outputs = {nixpkgs, ...}: {
            5|     nixosConfigurations.containerRepro = nixpkgs.lib.nixosSystem {
             |     ^
            6|       system = "x86_64-linux";

       (stack trace truncated; use '--show-trace' to show the full trace)

       error:
       Failed assertions:
       - The following users have a primary group that is undefined: onlyFailsInContainer
       Hint: Add this to your NixOS configuration:
         users.groups.onlyOnHost = {};
```
4. Observe that nothing in the error points at the "inner" container config & get really confused why there's a missing group.

### Expected behavior

Error messages (especially asserts, as they always seem to bite me!) from containers' builds should indicate what container they originated in.

### Additional context

I suspect it would be possible (if a bit conceptually displeasing) to pass a patched nixpkgs library into a container, which adds some context to assertion or log messages? I hope it's possible, at least!

### Notify maintainers

(I don't know who is responsible for lightweight containers, sorry)

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.63, NixOS, 23.05 (Stoat), 23.05.20231124.cbd3f37`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.6`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/271875
