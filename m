From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs: use more shared libs
Date: Thu, 29 May 2025 10:52:20 +0000
Message-ID: <401454.rc2113703973@nixpkgs.nixlore.dev>
In-Reply-To: <401454.patch.7d59736e284f@nixpkgs.nixlore.dev>
References: <401454@nixpkgs.nixlore.dev> <401454.patch.7d59736e284f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401454#discussion_r2113703973
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/nodejs/v20.nix b/pkgs/development/web/nodejs/v20.nix
> @@ -55,5 +55,20 @@ buildNodejs {
> [...]
> +    })
> +    (fetchpatch2 {
> +      url = "https://github.com/nodejs/node/commit/4454d09e8f7225ec1b576ef86c8705bca63a136c.patch?full_index=1";
> +      hash = "sha256-M6eme92cY1dhu1I5/v7Tcd3iSlQi5ZeC48qwLoYj2iA=";
> +    })
> +    # update tests for nghttp2 1.65
> +    (fetchpatch2 {
> +      url = "https://github.com/nodejs/node/pull/58293.diff?full_index=1";

FYI, the procedure for unmerged PRs would be to vendor the patch in nixpkgs.

(My understanding is that you want to replace this with the merged commits once the PR is merged.)
