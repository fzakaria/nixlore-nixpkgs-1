From: "frogamic" <frogamic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pynitrokey: 0.4.40 -> 0.4.42
Date: Fri, 17 Nov 2023 23:18:35 +0000
Message-ID: <265789.rc1397982620@nixpkgs.nixlore.dev>
In-Reply-To: <265789.rc1397863687@nixpkgs.nixlore.dev>
References: <265789@nixpkgs.nixlore.dev> <265789.rc1397863687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265789#discussion_r1397982620
X-GitHub-Login: frogamic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/pynitrokey/default.nix b/pkgs/tools/security/pynitrokey/default.nix
> @@ -4,47 +4,50 @@
> [...]
>  
>    nativeBuildInputs = [
>      flit-core
>      pythonRelaxDepsHook
> +    installShellFiles
>    ];
>  
>    # FIXME: does pythonRelaxDepsHook not work for pypaBuildHook + flit-core?

Thank you for pointing this out, I was confused since I read the same thing when looking at nitrokey-app2, I now realise that it is `pypaBuildFlags = [ "--skip-dependency-check" ];` causing pynitrokey to work anyway.
