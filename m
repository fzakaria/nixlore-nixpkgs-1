From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ci/eval/release-checks: init
Date: Thu, 15 May 2025 01:58:44 +0000
Message-ID: <406825.rc2090057074@nixpkgs.nixlore.dev>
In-Reply-To: <406825.rc2088215659@nixpkgs.nixlore.dev>
References: <406825@nixpkgs.nixlore.dev> <406825.rc2088215659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406825#discussion_r2090057074
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/eval/release-checks.nix b/ci/eval/release-checks.nix
> @@ -0,0 +1,127 @@
> [...]
> +
> +      touch "$out"
> +    '';
> +
> +    attrpathsPurity = runCommand "attrpaths-purity-check" { } ''
> +      if ! diff -u ${attrpaths}/paths.json ${attrpaths'}/paths.json; then
> +        echo
> +        echo "Error: Nixpkgs evaluation depends on Nixpkgs path"

I guess I can do the first `echo` then `nixErrorLog` just fine since all of our logs still look at stdout/stderr, but still interested in your thoughts before making that change.
