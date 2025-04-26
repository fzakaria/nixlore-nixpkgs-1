From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] black-macchiato: Fix failing tests
Date: Sat, 26 Apr 2025 13:02:19 +0000
Message-ID: <402010.rc2061299329@nixpkgs.nixlore.dev>
In-Reply-To: <402010.patch.67b99bb8830f@nixpkgs.nixlore.dev>
References: <402010@nixpkgs.nixlore.dev> <402010.patch.67b99bb8830f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402010#discussion_r2061299329
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/black-macchiato/default.nix b/pkgs/development/python-modules/black-macchiato/default.nix
> @@ -21,6 +22,14 @@ buildPythonPackage rec {
>      sha256 = "0lc9w50nlbmlzj44krk7kxcia202fhybbnwfh77xixlc7vb4rayl";
>    };
>  
> +  patches = [
> +    # fix empty multi-line string test
> +    (fetchpatch {
> +      url = "https://github.com/wbolster/black-macchiato/pull/17/commits/8da72f54548aad840a8808eee8e6ca2167044b97.patch";

Patches from unmerged PRs should be vendored, see https://github.com/NixOS/nixpkgs/tree/master/pkgs#vendoring-patches
