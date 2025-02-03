From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] changelogging: init at 0.7.0
Date: Mon, 03 Feb 2025 15:35:38 +0000
Message-ID: <372645.rc1939595614@nixpkgs.nixlore.dev>
In-Reply-To: <372645.patch.3ad21240eb23@nixpkgs.nixlore.dev>
References: <372645@nixpkgs.nixlore.dev> <372645.patch.3ad21240eb23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372645#discussion_r1939595614
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/changelogging/package.nix b/pkgs/by-name/ch/changelogging/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  meta = {
> +    description = "CLI tool for building changelogs from fragments";
> +    homepage = "https://github.com/nekitdev/changelogging";
> +    changelog = "https://github.com/nekitdev/changelogging/releases/tag/v${version}";
> +    platforms = lib.platforms.all;
> +    license = lib.licenses.mit;
> +    maintainers = [ lib.maintainers.nekitdev ];

Note: `with lib.maintainers; [ ...` is generally considered OK here. Just the general `with lib;` can be confusing and increases evaluation time. I would leave it like this for now, though. If there ever are multiple maintainers, it can be changed.
