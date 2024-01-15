From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] writeShellApplication: Document and extend arguments
Date: Mon, 15 Jan 2024 21:41:57 +0000
Message-ID: <280592.rc1452759295@nixpkgs.nixlore.dev>
In-Reply-To: <280592.patch.63f7c9b415fa@nixpkgs.nixlore.dev>
References: <280592@nixpkgs.nixlore.dev> <280592.patch.63f7c9b415fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280592#discussion_r1452759295
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders/default.nix b/pkgs/build-support/trivial-builders/default.nix
> @@ -367,6 +367,7 @@ rec {
>      , text
>      , runtimeShell ? runtimeShell'
>      , runtimeInputs ? [ ]
> +    , runtimeEnv ? null

This reminds me of `makeWrapper`, which provides the same functionality via `--set <VAR> <VALUE>`. How about we make this function internally use `makeWrapper` instead? We can then also use `--prefix PATH : ${makeBinPath runtimeInputs}`.
