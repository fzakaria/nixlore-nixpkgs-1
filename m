From: "Kamillaova" <Kamillaova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] postfixadmin: 3.3.13 -> 3.3.15
Date: Fri, 06 Dec 2024 20:30:40 +0000
Message-ID: <362517.rc1873949111@nixpkgs.nixlore.dev>
In-Reply-To: <362517.patch.622033733c68@nixpkgs.nixlore.dev>
References: <362517@nixpkgs.nixlore.dev> <362517.patch.622033733c68@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362517#discussion_r1873949111
X-GitHub-Login: Kamillaova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/postfixadmin/package.nix b/pkgs/by-name/po/postfixadmin/package.nix
> @@ -1,30 +1,48 @@
> [...]
> +    rev = "refs/tags/postfixadmin-${finalAttrs.version}";
> +    sha256 = "sha256-T7KRD0ihtWcvJB6pZxXThFHerL5AGd8+mCg8UIXPZ4g=";
>    };
>  
> +  patches = [
> +    # Fix https://github.com/postfixadmin/postfixadmin/issues/872
> +    (fetchpatch2 {
> +      url = "https://github.com/postfixadmin/postfixadmin/commit/8ec9140673afd9996a3f81cca600ea0e5bd31cf8.patch";

@DavidGoodwin is it ok to apply this commit as a patch to 3.3.14?
