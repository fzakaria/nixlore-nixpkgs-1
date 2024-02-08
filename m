From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tgpt: 2.0.4 -> 2.7.1, set `passthru.updateScript`, move to `by-name`
Date: Thu, 08 Feb 2024 17:48:45 +0000
Message-ID: <286236.rc1483369785@nixpkgs.nixlore.dev>
In-Reply-To: <286236.rc1483341630@nixpkgs.nixlore.dev>
References: <286236@nixpkgs.nixlore.dev> <286236.rc1483341630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286236#discussion_r1483369785
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tg/tgpt/package.nix b/pkgs/by-name/tg/tgpt/package.nix
> @@ -1,26 +1,29 @@
>  { lib
>  , buildGoModule
>  , fetchFromGitHub
> +, nix-update-script

If the bot picked up the release without setting `passthru.updateScript`, I wouldn't have started this PR :)

Also, this is to make it easier for contributors to bump the version, in case the bot's build fails. Which happened in this case, some tests are failing that I'm investigating a bit.
