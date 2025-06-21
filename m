From: "Doosty" <Doosty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-rebuild-ng: `--build-host` and `--target-host`
Date: Sat, 21 Jun 2025 23:41:20 +0000
Message-ID: <418868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/418868
X-GitHub-Login: Doosty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to [these docs](https://github.com/NixOS/nixpkgs/tree/master/pkgs/by-name/ni/nixos-rebuild-ng#breaking-changes) the `--build-host` & `--target-host` dont have the same behavior anymore in `nixos-rebuild-ng`. This breaks a use case where i want to deploy to a different architecture like from `x86_64-linux` to a remote `aarch64` and build on that remote device without needing to build locally with qemu. In this case even when specifying `--build-host myaarch64box` i just get `error: a aarch64-linux is required to build but I am a x86_64-linux` . I see in the docs that we are now expected to use `ssh myaarch64box -- nixos-rebuild --flake .#myhostname` but that would require me to manually copy over the flake configuration to the target-host each time and set the flake path in the command. I suppose this could be scripted but until now that functionality was included in `nixos-rebuild` and it also makes more difficult the management of secrets. Advice appreciated, thanks.

### Nixpkgs version
Unstable (25.11)

### Notify maintainers
@thiagokokada

---
GitHub: https://github.com/NixOS/nixpkgs/issues/418868
