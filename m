From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] freshrss-extensions: init
Date: Sat, 11 May 2024 07:56:44 +0000
Message-ID: <307459.rc1597392654@nixpkgs.nixlore.dev>
In-Reply-To: <307459.patch.bf3e0af6baff@nixpkgs.nixlore.dev>
References: <307459@nixpkgs.nixlore.dev> <307459.patch.bf3e0af6baff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307459#discussion_r1597392654
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/freshrss/extensions/default.nix b/pkgs/servers/web-apps/freshrss/extensions/default.nix
> @@ -0,0 +1,137 @@
> [...]
> +, lib
> +, fetchFromGitHub
> +, fetchFromGitLab
> +, freshrss-utils
> +}:
> +
> +let
> +  inherit (freshrss-utils) buildFreshRssExtension;

I'm thinking that it can be imported here instead.
```suggestion
  buildFreshRssExtension = (callPackage ./freshrss-utils.nix {}).buildFreshRssExtension;
```
