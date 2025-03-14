From: "josh" <josh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.llm-ollama: 0.8.2 -> 0.9.1
Date: Fri, 14 Mar 2025 20:30:29 +0000
Message-ID: <387600.rc1996238611@nixpkgs.nixlore.dev>
In-Reply-To: <387600.patch.2b77c05accc2@nixpkgs.nixlore.dev>
References: <387600@nixpkgs.nixlore.dev> <387600.patch.2b77c05accc2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387600#discussion_r1996238611
X-GitHub-Login: josh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/llm-ollama/default.nix b/pkgs/development/python-modules/llm-ollama/default.nix
> @@ -60,6 +59,7 @@ buildPythonPackage rec {
>    passthru.tests = {
>      llm-plugin = callPackage ./tests/llm-plugin.nix { };
>    };
> +  passthru.updateScript = nix-update-script { };

It was mentioned to me over on https://github.com/NixOS/nixpkgs/pull/386438#discussion_r1976682840 that all python packages automatically get an `updateScript`.

```
$ nix eval --json nixpkgs#python312Packages.llm-ollama.passthru.updateScript
["/nix/store/p4rdfwjiddrmcz6zh2pz13r779cy92vy-update-python-libraries","/nix/store/0yw40qnrar3lvc5hax5n49abl57apjbn-source/pkgs/development/python-modules/llm-ollama/default.nix"]
```
