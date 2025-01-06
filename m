From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] update cursor to 0.44.11, add multi-platform support, modify update sh
Date: Mon, 06 Jan 2025 00:37:56 +0000
Message-ID: <371260.rc1903383981@nixpkgs.nixlore.dev>
In-Reply-To: <371260.patch.aaa1625d3ce3@nixpkgs.nixlore.dev>
References: <371260@nixpkgs.nixlore.dev> <371260.patch.aaa1625d3ce3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371260#discussion_r1903383981
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/code-cursor/package.nix b/pkgs/by-name/co/code-cursor/package.nix
> @@ -5,68 +5,114 @@
> [...]
> +      update-source-version code-cursor "$version"
> +    else
> +      echo "code-cursor is already up to date at version $version"
>      fi
>    '';
> 
> -  meta = {
> +  meta = with lib; {

`with lib` is deprecated, please remove and refer to lib inline (as per the original file).

Background: https://discourse.nixos.org/t/why-are-there-so-many-ways-to-reference-lib-and-do-they-matter/2920
