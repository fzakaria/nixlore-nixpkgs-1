From: "Pablito2020" <Pablito2020@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] pass: add tail extension
Date: Tue, 02 Jul 2024 12:47:10 +0000
Message-ID: <322735.rc1662454677@nixpkgs.nixlore.dev>
In-Reply-To: <322735.rc1661921979@nixpkgs.nixlore.dev>
References: <322735@nixpkgs.nixlore.dev> <322735.rc1661921979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322735#discussion_r1662454677
X-GitHub-Login: Pablito2020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/pass/extensions/tail.nix b/pkgs/tools/security/pass/extensions/tail.nix
> @@ -0,0 +1,30 @@
> [...]
> +  dontBuild = true;
> +
> +  installFlags = [
> +    "PREFIX=$(out)"
> +    "BASHCOMPDIR=$(out)/share/bash-completion/completions"
> +  ];
> +
> +  meta = with lib; {

Okey, may I ask why? I mean in my eyes adding "with lib;" makes the code easier to read, but I can see that when you have a lot of attributes you don't know which ones are comming from lib and which ones are not.
