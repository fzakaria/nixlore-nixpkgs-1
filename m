From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mongodb-6_0: add patch to fix broken build
Date: Mon, 11 Mar 2024 15:53:19 +0000
Message-ID: <293556.rc1519960791@nixpkgs.nixlore.dev>
In-Reply-To: <293556.rc1519944295@nixpkgs.nixlore.dev>
References: <293556@nixpkgs.nixlore.dev> <293556.rc1519944295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293556#discussion_r1519960791
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nosql/mongodb/6.0.nix b/pkgs/servers/nosql/mongodb/6.0.nix
> @@ -9,6 +9,10 @@ buildMongoDB {
>    version = "6.0.13";
>    sha256 = "sha256-BD3XrTdv4sCa3h37o1A2s3/R0R8zHiR59a4pY0RxLGU=";
>    patches = [
> +    # Patches a bug that it couldn't build MongoDB 6.0 on gcc 13 because a include in ctype.h was missing
> +    # PR at https://github.com/NixOS/nixpkgs/pull/293556

Having a comment on top of a patch is often required when introducing a patch. I guess a link to the PR means that the patch should be removed at the next bump?
