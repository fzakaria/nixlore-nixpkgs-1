From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `singularity` fails to run images
Date: Thu, 14 Mar 2024 07:19:45 +0000
Message-ID: <295809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295809
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Nixpkgs's package of Sylabs SingularityCE (`singularity`) now fails to execute image.

After initial examination, the known cause is the failure to substitute default FHS `PATH`s for some files, but the fix is WIP.

### Steps To Reproduce
Steps to reproduce the behavior:
1. `cd NixOS/nixpkgs`
2. `nix run .#singularity exec -- "$(nix build .#singularity.tests.image-hello-cowsay --print-out-paths)" hello | nix run .#apptainer exec -- "$(nix build .#apptainer.tests.image-hello-cowsay --print-out-paths)" cowsay`
3. See error.

### Expected behavior
`singularity exec <image> <commands>` should succeed.
```
 _______________
< Hello, world! >
 ---------------
        \   ^__^
         \  (oo)\_______
            (__)\       )\/\
                ||----w |
                ||     ||
```
### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers
@jbedo @ShamrockLee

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
GitHub: https://github.com/NixOS/nixpkgs/issues/295809
