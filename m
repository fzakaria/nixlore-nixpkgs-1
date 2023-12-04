From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sgfutils: init at 0.25-unstable-2017-11-27
Date: Mon, 04 Dec 2023 21:34:59 +0000
Message-ID: <271166.rc1414529048@nixpkgs.nixlore.dev>
In-Reply-To: <271166.patch.def748adb46d@nixpkgs.nixlore.dev>
References: <271166@nixpkgs.nixlore.dev> <271166.patch.def748adb46d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271166#discussion_r1414529048
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sg/sgfutils/package.nix b/pkgs/by-name/sg/sgfutils/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +  version = "0.25-unstable-2017-11-27";
> +  src = fetchFromGitHub {
> +    owner = "yangboz";
> +    repo = "sgfutils";
> +    rev = "11ab171c46cc16cc71ac6fc901d38ea88d6532a4";
> +    hash = "sha256-KWYgTxz32WK3MKouj1WAJtZmleKt5giCpzQPwfWruZQ=";
> +  };
> +  buildInputs = [ openssl makeWrapper ] ++ lib.optionals stdenv.isDarwin [ iconv ];

sorry one more thing. I think `makeWrapper` should be part of `nativeBuildInputs` rather than build inputs.
