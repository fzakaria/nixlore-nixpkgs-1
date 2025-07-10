From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Depthaiv3 alpha15
Date: Thu, 10 Jul 2025 12:40:40 +0000
Message-ID: <402019.rc2197627271@nixpkgs.nixlore.dev>
In-Reply-To: <402019.patch.b86b6dbe1e73@nixpkgs.nixlore.dev>
References: <402019@nixpkgs.nixlore.dev> <402019.patch.b86b6dbe1e73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402019#discussion_r2197627271
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/depthai-core/generic.nix b/pkgs/by-name/de/depthai-core/generic.nix
> @@ -0,0 +1,315 @@
> [...]
> +  catch2_3WithSharedLibs = catch2_3.overrideAttrs (oldAttrs: {
> +    cmakeFlags = (oldAttrs.cmakeFlags or [ ]) ++ [
> +      "-DBUILD_SHARED_LIBS=ON"
> +    ];
> +  });
> +
> +  # Latest commits are not compatible, use older version
> +  ws-protocolCompat = ws-protocol.overrideAttrs (old: {

Non-blocking, but:

1. Has this been reported yet;
2. If it has, can you add a comment with a link to the issue?

Also, is there a specific commit that broke it? If so, consider adding a patch that reverts that commit.
