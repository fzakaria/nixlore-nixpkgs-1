From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] gauge: add plugin support
Date: Mon, 15 Apr 2024 16:07:16 +0000
Message-ID: <295283.rc1566037102@nixpkgs.nixlore.dev>
In-Reply-To: <295283.patch.53d13d417fc2@nixpkgs.nixlore.dev>
References: <295283@nixpkgs.nixlore.dev> <295283.patch.53d13d417fc2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295283#discussion_r1566037102
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/gauge/plugins/make-gauge-plugin.nix b/pkgs/development/tools/gauge/plugins/make-gauge-plugin.nix
> @@ -0,0 +1,104 @@
> [...]
> +let
> +  otherArgs = lib.attrsets.removeAttrs args [ "name" "data" "repo" "releasePrefix" "systemMap" ];
> +  inherit (stdenvNoCC.hostPlatform) system;
> +  isMultiArch = systemMap != null;
> +  inherit (if isMultiArch then data.${system} else data) url hash;
> +in
> +stdenvNoCC.mkDerivation (finalAttrs: (lib.recursiveUpdate {
> +  pname = "gauge-plugin-${name}";

```suggestion
  pname = "gauge-plugin-${pname}";
```
Maybe less confusing
