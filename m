From: "mz-pdm" <mz-pdm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: digikam: User scripts in the batch queue manager don't work
Date: Sat, 30 Dec 2023 18:19:21 +0000
Message-ID: <277765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/277765
X-GitHub-Login: mz-pdm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When user scripts are run in the batch queue manager, they are not invoked at all and errors are reported.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Run digiKam.
2. Add an image to a batch queue.
3. Enter the batch queue manager.
4. Assign "User Shell Script" tool.
5. Add any shell command to "Shell Script:" field.
6. Run the queue.

### Expected behavior
The given shell command is executed.

### Actual behavior
The given shell command is not executed and errors are reported (most notably that the script returned with 255 exit code).

### Additional context
The problem is that digiKam invokes the user script with /bin/bash now and /bin/bash doesn't exist on NixOS.
Look for "/bin/bash" in userscript.cpp and elsewhere.

### Notify maintainers
@sledgehammervampire 

### Metadata
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.69, NixOS, 23.11 (Tapir), 23.11.2217.d02d818f22c7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(pdm): `""`
 - channels(root): `"nixos-23.11, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/277765
