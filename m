From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ci/eval/release-checks: init
Date: Wed, 14 May 2025 07:06:16 +0000
Message-ID: <406825.rc2088207528@nixpkgs.nixlore.dev>
In-Reply-To: <406825.patch.c5ecf2ed1ed2@nixpkgs.nixlore.dev>
References: <406825@nixpkgs.nixlore.dev> <406825.patch.c5ecf2ed1ed2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406825#discussion_r2088207528
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/eval/release-checks.nix b/ci/eval/release-checks.nix
> @@ -0,0 +1,127 @@
> [...]
> +  quickTest ? false,
> +}:
> +
> +let
> +  # no point in pulling in another builder for this
> +  abortSource = runCommand "dont-use-nix-path-in-nixpkgs.nix" { } ''
> +    echo 'builtins.abort "Illegal use of <nixpkgs> in Nixpkgs"' > "$out"
> +  '';

"We have `echo ... > $out` at home!"

The `echo ... > $out` at home:
```suggestion
  abortSource = builtins.toFile "dont-use-nix-path-in-nixpkgs.nix" ''
    builtins.abort "Illegal use of <nixpkgs> in Nixpkgs"
  '';
```
