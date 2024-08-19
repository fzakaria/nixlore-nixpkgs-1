From: "gaykitty" <gaykitty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stargazer: 1.2.1 -> 1.3.0
Date: Mon, 19 Aug 2024 20:58:31 +0000
Message-ID: <335272.rc1722342074@nixpkgs.nixlore.dev>
In-Reply-To: <335272.rc1722335135@nixpkgs.nixlore.dev>
References: <335272@nixpkgs.nixlore.dev> <335272.rc1722335135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335272#discussion_r1722342074
X-GitHub-Login: gaykitty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/gemini/stargazer/default.nix b/pkgs/servers/gemini/stargazer/default.nix
> @@ -6,25 +6,25 @@
> [...]
>  
> -  doCheck = false; # Uses external testing framework that requires network
> -
> -  passthru.tests = {
> -    basic-functionality = nixosTests.stargazer;
> +  passthru = {
> +    tests.basic-functionality = nixosTests.stargazer;
> +    updateScript = nix-update-script { };

It does, however I added that in hopes it'd allow the nixpkgs-update bot to work with stargazer, which it currently does not.
