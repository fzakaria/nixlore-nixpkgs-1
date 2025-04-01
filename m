From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vpkedit: init at 4.4.2
Date: Tue, 01 Apr 2025 06:34:35 +0000
Message-ID: <391455.rc2022233839@nixpkgs.nixlore.dev>
In-Reply-To: <391455.patch.7a8f7eaaef4b@nixpkgs.nixlore.dev>
References: <391455@nixpkgs.nixlore.dev> <391455.patch.7a8f7eaaef4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391455#discussion_r2022233839
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vp/vpkedit/package.nix b/pkgs/by-name/vp/vpkedit/package.nix
> @@ -0,0 +1,108 @@
> [...]
> +  pname = "vpkedit";
> +  version = "4.4.2";
> +
> +  src = fetchgit {
> +    url = "https://github.com/craftablescience/VPKEdit.git";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-bxY190G12djkyfprrNt83+qzya44fnYV6Ij7D8SWelQ=";
> +    fetchSubmodules = true;

```suggestion
    fetchSubmodules = true;
    hash = "sha256-bxY190G12djkyfprrNt83+qzya44fnYV6Ij7D8SWelQ=";
```
Nit: as `fetchSubmodules`  influences the `hash`, it makes more sense to have it above.
