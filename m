From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Avoid top-level `with` in `pkgs/build-support`
Date: Sat, 16 Mar 2024 15:15:42 +0000
Message-ID: <295946.rc1527187478@nixpkgs.nixlore.dev>
In-Reply-To: <295946.patch.fe632458c9d6@nixpkgs.nixlore.dev>
References: <295946@nixpkgs.nixlore.dev> <295946.patch.fe632458c9d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295946#discussion_r1527187478
X-GitHub-Login: fricklerhandwerk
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

I don't think this is necessary, because you're pulling the definition out of it's natural context.
