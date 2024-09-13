From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Adding crab hole
Date: Fri, 13 Sep 2024 15:18:26 +0000
Message-ID: <341598.rc1759057989@nixpkgs.nixlore.dev>
In-Reply-To: <341598.patch.bd4a6b9aaec4@nixpkgs.nixlore.dev>
References: <341598@nixpkgs.nixlore.dev> <341598.patch.bd4a6b9aaec4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341598#discussion_r1759057989
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/crab-hole.nix b/nixos/modules/services/networking/crab-hole.nix
> @@ -0,0 +1,352 @@
> [...]
> +  configFormat = pkgs.formats.toml { };
> +  filename = file: lib.lists.last (builtins.split "/" (builtins.toString file));
> +in
> +{
> +  options = {
> +    services.crab-hole = {
> +      enable = mkEnableOption "Crab-hole Service";
> +

```suggestion
      package = lib.mkPackageOption pkgs "crab-hole" { };
```
