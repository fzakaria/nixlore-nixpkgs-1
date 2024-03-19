From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Avoid top-level `with` in `pkgs/build-support`
Date: Tue, 19 Mar 2024 16:43:04 +0000
Message-ID: <295946.rc1530737387@nixpkgs.nixlore.dev>
In-Reply-To: <295946.rc1527187478@nixpkgs.nixlore.dev>
References: <295946@nixpkgs.nixlore.dev> <295946.rc1527187478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295946#discussion_r1530737387
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/coq/extra-lib.nix b/pkgs/build-support/coq/extra-lib.nix
> @@ -1,22 +1,41 @@
> [...]
>  
> -       - truncate 4 "1.2.3-stuff"
> -         => "1.2.3.stuff"
> -    */
> +  opTruncate = op: v0: v: let n = length (splitVersion v0); in
> +    op (truncate n v) (truncate n v0);
> +
> +  range = low: high: pred.inter (versions.isGe low) (versions.isLe high);

Reverted https://github.com/NixOS/nixpkgs/pull/295946/commits/8b84f3ace020939bd4a88df8e5b56a77180c22aa.
