From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] k3s_1_29: 1.29.0+k3s1 -> 1.29.1+k3s2
Date: Sun, 18 Feb 2024 15:34:16 +0000
Message-ID: <287792.rc1493790570@nixpkgs.nixlore.dev>
In-Reply-To: <287792.rc1493737650@nixpkgs.nixlore.dev>
References: <287792@nixpkgs.nixlore.dev> <287792.rc1493737650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287792#discussion_r1493790570
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/k3s/builder.nix b/pkgs/applications/networking/cluster/k3s/builder.nix
> @@ -184,6 +185,16 @@ let
> [...]
> +      # Disable: Add runtime checking of golang version
> +      lib.optional (lib.versionAtLeast k3sVersion "1.28")
> +        (fetchpatch {
> +          # https://github.com/k3s-io/k3s/pull/9054
> +          url = "https://github.com/k3s-io/k3s/commit/b297996b9252b02e56e9425f55f6becbf6bb7832.patch";
> +          hash = "sha256-xBOY2jnLhT9dtVKtq26V9QUnuX1q6E/9UcO9IaU719U=";
> +          revert = true;
> +        });

I don't know what to answer you. Someone could just say the opposite if I had used `lib.optionals` as it is a single item and the extra `[ ]` being unnecessary. Which has happened before (no kidding).
There is no extra patch to be included there. Usually I wouldn't mind doing what is asked. But both commits depend on each other and the hash of commit changing would require the update of other PRs and repositories that cherry-pick these commits. (This PR is long overdue and is causing issues in other places.) As it has no functional effect but to create new problems. I'd rather leave this as it is. I hope you understand.
