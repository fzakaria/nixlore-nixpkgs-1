From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mackup: 0.8.40 -> 0.8.41
Date: Sun, 01 Sep 2024 16:05:19 +0000
Message-ID: <333199.rc1740154493@nixpkgs.nixlore.dev>
In-Reply-To: <333199.patch.3a55d6d070f2@nixpkgs.nixlore.dev>
References: <333199@nixpkgs.nixlore.dev> <333199.patch.3a55d6d070f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333199#discussion_r1740154493
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/mackup/package.nix b/pkgs/by-name/ma/mackup/package.nix
> @@ -3,29 +3,19 @@
> [...]
>    pyproject = true;
>  
>    src = fetchFromGitHub {
>      owner = "lra";
>      repo = "mackup";
> -    rev = "refs/tags/${version}";
> -    hash = "sha256-hAIl9nGFRaROlt764IZg4ejw+b1dpnYpiYq4CB9dJqQ=";
> +    rev = "${version}";

This should stay as refs/tags/... is guaranteed to be a tag. Just using plain version could also be a branch.
