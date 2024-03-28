From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add buildDubPackage and dub-to-nix for building dub based packages
Date: Thu, 28 Mar 2024 03:35:40 +0000
Message-ID: <299618.rc1542269690@nixpkgs.nixlore.dev>
In-Reply-To: <299618.patch.1557b3394dca@nixpkgs.nixlore.dev>
References: <299618@nixpkgs.nixlore.dev> <299618.patch.1557b3394dca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299618#discussion_r1542269690
X-GitHub-Login: Atemu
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

This would probably make sense to have in buildDubPackage.
