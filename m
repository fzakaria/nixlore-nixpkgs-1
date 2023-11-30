From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sgfutils: init at 0.25-unstable-2017-11-27
Date: Thu, 30 Nov 2023 12:12:41 +0000
Message-ID: <271166.rc1410584996@nixpkgs.nixlore.dev>
In-Reply-To: <271166@nixpkgs.nixlore.dev>
References: <271166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271166#discussion_r1410584996
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/sgfutils/default.nix b/pkgs/games/sgfutils/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  buildInputs = [ openssl makeWrapper ] ++ lib.optionals stdenv.isDarwin [ iconv ];
> +  src = fetchFromGitHub {
> +    owner = "yangboz";
> +    repo = "sgfutils";
> +    rev = "11ab171c46cc16cc71ac6fc901d38ea88d6532a4";
> +    hash = "sha256-KWYgTxz32WK3MKouj1WAJtZmleKt5giCpzQPwfWruZQ=";
> +  };
> +  buildPhase = "make all";

```suggestion
  buildPhase = ''
    runHook preBuild
    make all
    runHook postBuild
  '';
```

When overriding a standard phase, make sure to call the pre and post hooks. Same review for `installPhase`.
