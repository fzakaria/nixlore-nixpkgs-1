From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lapce: pass correct version during lapce compilation
Date: Fri, 08 Dec 2023 14:23:06 +0000
Message-ID: <272782.rc1420538906@nixpkgs.nixlore.dev>
In-Reply-To: <272782.patch.aecf87df1c07@nixpkgs.nixlore.dev>
References: <272782@nixpkgs.nixlore.dev> <272782.patch.aecf87df1c07@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272782#discussion_r1420538906
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/lapce/default.nix b/pkgs/applications/editors/lapce/default.nix
> @@ -97,6 +97,9 @@ rustPlatform.buildRustPackage rec {
>    # Get openssl-sys to use pkg-config
>    OPENSSL_NO_VENDOR = 1;
>  
> +  # This variable is read by build script, so that Lapce editor knows its version
> +  RELEASE_TAG_NAME = "v${version}";

```suggestion
  env.RELEASE_TAG_NAME = "v${version}";
```
