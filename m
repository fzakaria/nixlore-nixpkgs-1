From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] binlore: migrate override lore to package passthru
Date: Sat, 15 Jun 2024 19:57:34 +0000
Message-ID: <311811.rc1641431716@nixpkgs.nixlore.dev>
In-Reply-To: <311811.rc1632405240@nixpkgs.nixlore.dev>
References: <311811@nixpkgs.nixlore.dev> <311811.rc1632405240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311811#discussion_r1641431716
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/binlore/default.nix b/pkgs/development/tools/analysis/binlore/default.nix
> @@ -56,58 +56,160 @@ let
> [...]
>      done
>    '');
> -  # TODO: echo for debug, can be removed at some point
> +
> +  /*
> +    Output a directory containing lore for a single drv.
> +
> +    This produces lore for the derivation (via lore.callback) and

I didn't really like this, either, but I'm trying to keep the change from sprawling out. 

In the next push I'll optimistically rename the _new_ argument to `loreSynthesizingScript` since that's a bit more honest anyways. Do you think that satisfies the immediate concern?

(If not and you feel like it's a blocker, I'd prefer to rename them in a standalone clarity-focused changeset that does nothing but fiddle with the names?)
