From: "aduh95" <aduh95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs_20: 20.14.0 -> 20.15.0
Date: Sat, 22 Jun 2024 12:37:52 +0000
Message-ID: <321292.rc1649692308@nixpkgs.nixlore.dev>
In-Reply-To: <321292.rc1649640461@nixpkgs.nixlore.dev>
References: <321292@nixpkgs.nixlore.dev> <321292.rc1649640461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321292#discussion_r1649692308
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/nodejs/v20.nix b/pkgs/development/web/nodejs/v20.nix
> @@ -19,5 +19,9 @@ buildNodejs {
>        url = "https://github.com/nodejs/node/commit/534c122de166cb6464b489f3e6a9a544ceb1c913.patch";
>        hash = "sha256-4q4LFsq4yU1xRwNsM1sJoNVphJCnxaVe2IyL6AeHJ/I=";
>      })
> +    (fetchpatch2 {

> such that a future maintainer updating the nix expression will know whether the patch has been incorporated upstream and can thus be removed from nixpkgs.

Once the commit is backported upstream, the patch won't apply, which will signal to whoever is trying to bump the version number that the patch should be removed, I don't see how the comment would help. The second example you provided does not contain such info, so I guess it's optional.

> please use a _stable_ URL for the patch

How is the URL I used not stable?

> fetched using `fetchpatch`, are preferred

Instead of `fetchpatch2`? I've heard the opposite. Can you explain why?
