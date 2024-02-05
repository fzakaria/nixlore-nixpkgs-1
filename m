From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] hare: unstable-2023-11-27 -> 0-unstable-2024-02-01
Date: Mon, 05 Feb 2024 04:59:22 +0000
Message-ID: <285932.rc1477667326@nixpkgs.nixlore.dev>
In-Reply-To: <285932.patch.d59e2b500e10@nixpkgs.nixlore.dev>
References: <285932@nixpkgs.nixlore.dev> <285932.patch.d59e2b500e10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285932#discussion_r1477667326
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/harec/package.nix b/pkgs/by-name/ha/harec/package.nix
> @@ -3,29 +3,33 @@
> [...]
>  let
>    # harec needs the dbgfile and dbgloc features implemented up to this commit.
>    # This can be dropped once 1.2 is released, for a possible release date see:
>    # https://lists.sr.ht/~mpu/qbe/%3CZPkmHE9KLohoEohE%40cloudsdale.the-delta.net.eu.org%3E
> -  qbe' = qbe.overrideAttrs (_old: {
> -    version = "1.1-unstable-2023-08-18";
> +  qbe' = qbe.overrideAttrs (old: {
> +    version = old.version + "-unstable-2024-01-12";

i don't think this is right

version should be set based on `rev`. If qbe gets updated to 1.2 but rev is still `852870...` then version should still be 1.1-unstable-2024-01-12
