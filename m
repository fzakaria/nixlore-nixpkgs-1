From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] testers.runCommand: init
Date: Tue, 31 Dec 2024 13:47:55 +0000
Message-ID: <333236.rc1900121935@nixpkgs.nixlore.dev>
In-Reply-To: <333236.rc1716098538@nixpkgs.nixlore.dev>
References: <333236@nixpkgs.nixlore.dev> <333236.rc1716098538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333236#discussion_r1900121935
X-GitHub-Login: nicoonoclaste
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

Yeah, it's quite useful.  However, `builtins.path` produces a string, not a derivation: for instance, `nix-build -A emptyFile` fails.

I don't know whether there actually are cases where that would be an issue in nixpkgs... but `nixpkgs-review` can find that out  :sweat_smile:
