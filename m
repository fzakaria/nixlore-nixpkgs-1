From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs_23: add patches to fix parallel-os test
Date: Sat, 16 Nov 2024 10:09:54 +0000
Message-ID: <356257.rc1844949913@nixpkgs.nixlore.dev>
In-Reply-To: <356257.rc1844426175@nixpkgs.nixlore.dev>
References: <356257@nixpkgs.nixlore.dev> <356257.rc1844426175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356257#discussion_r1844949913
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/nodejs/v23.nix b/pkgs/development/web/nodejs/v23.nix
> @@ -53,5 +53,15 @@ buildNodejs {
> [...]
> +    # Fix for https://github.com/NixOS/nixpkgs/issues/355919
> +    # FIXME: remove after a minor point release
> +    (fetchpatch2 {
> +      url = "https://github.com/nodejs/node/commit/a094a8166cd772f89e92b5deef168e5e599fa815.patch?full_index=1";
> +      hash = "sha256-5FZfozYWRa1ZI/f+e+xpdn974Jg2DbiHbua13XUQP5E=";
> +    })
> +    (fetchpatch2 {
> +      url = "https://github.com/nodejs/node/pull/55863/commits/f60cc5871b3950a078356dbd30cb16ba64890916.patch?full_index=1";

We do prefer in‐tree vendoring for unmerged patches, though.

Anyway, @aduh95 is an upstream Node developer and sent the PR you’re vendoring here, so I expect that it shouldn’t take too long to land (if it’s even the right thing to do, per the comment on it), and it doesn’t seem very high‐priority as basically nothing uses this version.
