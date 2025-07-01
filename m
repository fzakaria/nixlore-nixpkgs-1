From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] yt-dlp: use fetchFromGitHub, use `nix-update-script`, generate manpages with pandoc
Date: Tue, 01 Jul 2025 12:36:55 +0000
Message-ID: <421372.rc2177499277@nixpkgs.nixlore.dev>
In-Reply-To: <421372.rc2176447946@nixpkgs.nixlore.dev>
References: <421372@nixpkgs.nixlore.dev> <421372.rc2176447946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421372#discussion_r2177499277
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yt/yt-dlp/package.nix b/pkgs/by-name/yt/yt-dlp/package.nix
> @@ -1,29 +1,30 @@
> [...]
> -    inherit version;
> -    pname = "yt_dlp";
> -    hash = "sha256-JCtkjhoYqwS91MwXWjF/6Ow619AXXu6fmBkSYks9bIs=";
> +  src = fetchFromGitHub {
> +    owner = "yt-dlp";
> +    repo = "yt-dlp";
> +    tag = version;
> +    hash = "sha256-dwBe6oXh7G67kfiI6BqiC0ZHzleR7QlfMiTVXWYW85I=";

Is there a reason not to use fetchFromGitHub? Looking at #136010, the only benefit was reducing dependency on `zip`, `pandoc`, `installShellFiles`, `makeWrapper`, but those are not a concern anymore
