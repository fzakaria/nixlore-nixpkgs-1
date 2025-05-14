From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ci/eval/release-checks: init
Date: Wed, 14 May 2025 07:11:05 +0000
Message-ID: <406825.rc2088215659@nixpkgs.nixlore.dev>
In-Reply-To: <406825.patch.c5ecf2ed1ed2@nixpkgs.nixlore.dev>
References: <406825@nixpkgs.nixlore.dev> <406825.patch.c5ecf2ed1ed2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406825#discussion_r2088215659
X-GitHub-Login: ConnorBaker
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

```suggestion
        nixErrorLog "Nixpkgs evaluation depends on Nixpkgs path"
```

uses https://github.com/NixOS/nixpkgs/blob/3c5ac8ecfa2c25e33cbf31c6ddd0f5a9f2acec13/pkgs/stdenv/generic/setup.sh#L109-L113

Imagine I also made this same suggestion a few lines down for the other `echo` followed by `echo "Error:...`
