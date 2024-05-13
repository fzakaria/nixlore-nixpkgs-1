From: "patka-123" <patka-123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] symfony-cli: add build date
Date: Mon, 13 May 2024 13:55:13 +0000
Message-ID: <311345.rc1598521319@nixpkgs.nixlore.dev>
In-Reply-To: <311345.rc1598503212@nixpkgs.nixlore.dev>
References: <311345@nixpkgs.nixlore.dev> <311345.rc1598503212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311345#discussion_r1598521319
X-GitHub-Login: patka-123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sy/symfony-cli/package.nix b/pkgs/by-name/sy/symfony-cli/package.nix
> @@ -17,7 +17,13 @@ buildGoModule rec {
> [...]
>      repo = "symfony-cli";
>      rev = "v${version}";
> -    hash = "sha256-IanaxFhD0nAabr9w6ARCVie+sYW9bvgHoahsuHQYeqE=";
> +    hash = "sha256-UmGyIZk5s5A8ModafWMZqeJHdZ4fa+hAHi62pdlfJ8I=";
> +    leaveDotGit = true;
> +    postFetch = ''
> +      cd "$out"
> +      git log -1 --pretty=%cd --date=format:'%Y-%m-%dT%H:%M:%SZ' > $out/SOURCE_DATE

Sorry, should've been `git --git-dir $out/.git log -1 --pretty=%cd --date=format:'%Y-%m-%dT%H:%M:%SZ' > $out/SOURCE_DATE`
