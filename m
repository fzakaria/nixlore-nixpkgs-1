From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pysrt: drop nose dependency
Date: Sat, 27 Jul 2024 20:55:52 +0000
Message-ID: <330441.rc1694016768@nixpkgs.nixlore.dev>
In-Reply-To: <330441.patch.9e330e9464f7@nixpkgs.nixlore.dev>
References: <330441@nixpkgs.nixlore.dev> <330441.patch.9e330e9464f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330441#discussion_r1694016768
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pysrt/default.nix b/pkgs/development/python-modules/pysrt/default.nix
> @@ -18,16 +19,22 @@ buildPythonPackage rec {
> [...]
> +  nativeCheckInputs = [ pytestCheckHook ];
> +
> +  preCheck = ''
> +    for file in test_srtitem test_srtfile; do
> +      substituteInPlace tests/$file.py \
> +        --replace-fail "assertEquals" "assertEqual"
> +    done
> +  '';

This was actually fixed upstream; it might be better to just pin to the latest Git commit, or vendor the relevant commit. This is fine too though so I’ll merge if you don’t feel like doing that.
