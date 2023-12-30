From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] flake: allow specifying the lib argument to nixosSystem
Date: Sat, 30 Dec 2023 10:11:50 +0000
Message-ID: <273942.rc1438543113@nixpkgs.nixlore.dev>
In-Reply-To: <273942.patch.47d6b21930a6@nixpkgs.nixlore.dev>
References: <273942@nixpkgs.nixlore.dev> <273942.patch.47d6b21930a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273942#discussion_r1438543113
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/flake.nix b/flake.nix
> @@ -21,16 +21,35 @@
> [...]
> +          modules = [
> +            ./nixos/modules/profiles/minimal.nix
> +            ({ lib, ... }: lib.ifThisFunctionIsMissingTheTestFails {
> +              # Define a minimal config without eval warnings
> +              nixpkgs.hostPlatform = "x86_64-linux";
> +              boot.loader.grub.enable = false;
> +              fileSystems."/".device = "nodev";
> +              system.stateVersion = lib.versions.majorMinor lib.version;

```suggestion
              # See https://search.nixos.org/options?show=system.stateVersion&query=stateversion
              system.stateVersion = lib.versions.majorMinor lib.version; # DON'T do this in real configs!
```
