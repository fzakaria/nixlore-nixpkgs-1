From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ci/eval/release-checks: init
Date: Wed, 14 May 2025 18:18:32 +0000
Message-ID: <406825.rc2089497494@nixpkgs.nixlore.dev>
In-Reply-To: <406825.rc2088215659@nixpkgs.nixlore.dev>
References: <406825@nixpkgs.nixlore.dev> <406825.rc2088215659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406825#discussion_r2089497494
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

I think I'd rather keep the first `echo` so that the diff is separated from the log, wdyt?
