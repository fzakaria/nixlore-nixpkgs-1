From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] go_1_20: remove; unpin depending packages, fix or mark broken
Date: Thu, 14 Mar 2024 09:30:55 +0000
Message-ID: <295077.rc1524528024@nixpkgs.nixlore.dev>
In-Reply-To: <295077.patch.2b7586ec7c1f@nixpkgs.nixlore.dev>
References: <295077@nixpkgs.nixlore.dev> <295077.patch.2b7586ec7c1f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295077#discussion_r1524528024
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/misc/v2ray-geoip/default.nix b/pkgs/data/misc/v2ray-geoip/default.nix
> @@ -8,17 +9,24 @@
> [...]
> -      hash = "sha256-KSRgof78jScwnUeMtryj34J0mBsM/x9hFE4H9WtZUuM=";
> +      rev = version;
> +      hash = "sha256-xws/qLVrqfyDKcfwoUk4Lbpjj7gcpBNpMOSTQCDf4h8=";
>      };
>  
> +    patches = [
> +      (fetchpatch {
> +        url = "https://patch-diff.githubusercontent.com/raw/v2fly/geoip/pull/88.patch";

```suggestion
        url = "https://github.com/v2fly/geoip/commit/dfab705de96c660561454fb2e92abb7af06e8842.patch";
```
