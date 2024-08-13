From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] testers.runCommand: init
Date: Tue, 13 Aug 2024 23:34:03 +0000
Message-ID: <333236.rc1716098538@nixpkgs.nixlore.dev>
In-Reply-To: <333236.patch.18dd486bb9b5@nixpkgs.nixlore.dev>
References: <333236@nixpkgs.nixlore.dev> <333236.patch.18dd486bb9b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333236#discussion_r1716098538
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders/default.nix b/pkgs/build-support/trivial-builders/default.nix
> @@ -887,9 +887,8 @@ rec {
> [...]
>    emptyFile = runCommand "empty-file"
>      {
> -      outputHashAlgo = "sha256";
> +      outputHash = "sha256-d6xi4mKdjkX2JFicDIv5niSzpyI0m/Hnm8GGAIU04kY=";
>        outputHashMode = "recursive";
> -      outputHash = "0ip26j2h11n1kgkz36rl4akv694yz65hr72q4kv4b3lxcbi65b3p";
>        preferLocalBuild = true;
>      } "touch $out";

Digression:

I've learned about `builtins.path`, which as I understand it would be an alternate implementation that didn't depend on the `runCommand` machinery.
