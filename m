From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flarum: add fof extensions
Date: Tue, 20 Aug 2024 17:44:38 +0000
Message-ID: <336044.rc1723710497@nixpkgs.nixlore.dev>
In-Reply-To: <336044.rc1723626023@nixpkgs.nixlore.dev>
References: <336044@nixpkgs.nixlore.dev> <336044.rc1723626023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336044#discussion_r1723710497
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flarum/package.nix b/pkgs/by-name/fl/flarum/package.nix
> @@ -14,15 +16,27 @@ php.buildComposerProject (finalAttrs: {
>      hash = "sha256-kigUZpiHTM24XSz33VQYdeulG1YI5s/M02V7xue72VM=";
>    };
>  
> +  patches = [
> +    # Add useful extensions from https://github.com/FriendsOfFlarum
> +    # Extensions included: fof/upload, fof/polls, fof/subscribed
> +    (fetchpatch {
> +      url = "https://github.com/flarum/flarum/commit/aa4c8148f5614f437c9e7be4a5364e9d3303606f.patch";

This commit comes from your fork at https://github.com/fsagbuya/flarum/commit/aa4c8148f5614f437c9e7be4a5364e9d3303606f

Therefore, I would definitely favour a commit coming straight from the official project or switch back to a custom patch.
