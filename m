From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opengist: 1.7.5 -> 1.8.3
Date: Thu, 05 Dec 2024 16:46:33 +0000
Message-ID: <354830.rc1871743832@nixpkgs.nixlore.dev>
In-Reply-To: <354830.patch.cb8dd4a8adc9@nixpkgs.nixlore.dev>
References: <354830@nixpkgs.nixlore.dev> <354830.patch.cb8dd4a8adc9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354830#discussion_r1871743832
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opengist/package.nix b/pkgs/by-name/op/opengist/package.nix
> @@ -3,39 +3,35 @@
> [...]
> -
> -    nativeBuildInputs = [
> -      moreutils
> -      jq
> +    # TODO remove next version
> +    patches = [
> +      (fetchpatch {
> +        url = "https://github.com/thomiceli/opengist/pull/395.patch";

```suggestion
      # fix lock file
      # https://github.com/thomiceli/opengist/pull/395.patch
      (fetchpatch {
        url = "https://github.com/thomiceli/opengist/pull/395/commits/f77c624f73f18010c7e4360287d0a3c013c21c9d.patch";
```
