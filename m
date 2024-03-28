From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add buildDubPackage and dub-to-nix for building dub based packages
Date: Thu, 28 Mar 2024 15:40:36 +0000
Message-ID: <299618.rc1543191143@nixpkgs.nixlore.dev>
In-Reply-To: <299618.rc1542269690@nixpkgs.nixlore.dev>
References: <299618@nixpkgs.nixlore.dev> <299618.rc1542269690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299618#discussion_r1543191143
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/literate-programming/Literate/default.nix b/pkgs/development/tools/literate-programming/Literate/default.nix
> @@ -1,28 +1,48 @@
> [...]
> +  doCheck = true;
>  
> -  meta = with lib; {
> +  checkPhase = ''
> +    runHook preCheck
> +    dub test
> +    runHook postCheck
> +  '';

It turns out `Literate` didn't actually have any tests, but had a `Makefile` entry for testing. I'll try to build `serve-d` to test if the checking logic actually works.
