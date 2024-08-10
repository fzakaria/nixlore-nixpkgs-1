From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dua: 2.29.0 -> 2.29.1
Date: Sat, 10 Aug 2024 09:18:01 +0000
Message-ID: <333637.rc1712610922@nixpkgs.nixlore.dev>
In-Reply-To: <333637.patch.2b76c55b110c@nixpkgs.nixlore.dev>
References: <333637@nixpkgs.nixlore.dev> <333637.patch.2b76c55b110c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333637#discussion_r1712610922
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/dua/default.nix b/pkgs/tools/misc/dua/default.nix
> @@ -3,32 +3,37 @@
> [...]
>  
>    buildInputs = lib.optionals stdenv.isDarwin [
>      darwin.apple_sdk.frameworks.Foundation
>    ];
>  
>    doCheck = false;
>  
> +  passthru.updateScript = nix-update-script { };

I don't think this will work, because the patch will always need to be updated.
