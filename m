From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onedrive: patch to fix openssl error
Date: Sat, 07 Dec 2024 04:02:23 +0000
Message-ID: <362601.rc1874241127@nixpkgs.nixlore.dev>
In-Reply-To: <362601.patch.9b05844dc88d@nixpkgs.nixlore.dev>
References: <362601@nixpkgs.nixlore.dev> <362601.patch.9b05844dc88d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362601#discussion_r1874241127
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/on/onedrive/package.nix b/pkgs/by-name/on/onedrive/package.nix
> @@ -26,6 +27,15 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    };
>  
> +  patches = [
> +    # remove when updating to v2.5.4
> +    (fetchpatch {
> +      name = "fix-openssl-version-check-error.patch";
> +      url = "https://patch-diff.githubusercontent.com/raw/abraunegg/onedrive/pull/2981.patch";
> +      hash = "sha256-IMXCKYvdpk9Drb/bNDlVQl/hUhi1It0jQpFbT3qKzm0=";

```suggestion
      url = "https://github.com/abraunegg/onedrive/commit/d956318b184dc119d65d7a230154df4097171a6d.patch";
      hash = "";
```

https://github.com/abraunegg/onedrive/commit/d956318b184dc119d65d7a230154df4097171a6d

Patch generated from PR may not be stable.
