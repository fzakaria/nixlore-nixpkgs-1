From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libchewing: 0.6.0 -> 0.9.1
Date: Sun, 11 May 2025 17:07:36 +0000
Message-ID: <403791.rc2083574960@nixpkgs.nixlore.dev>
In-Reply-To: <403791.rc2083533345@nixpkgs.nixlore.dev>
References: <403791@nixpkgs.nixlore.dev> <403791.rc2083533345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403791#discussion_r2083574960
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libchewing/package.nix b/pkgs/by-name/li/libchewing/package.nix
> @@ -4,32 +4,54 @@
> [...]
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-5aeAsvTiUMTm+ibNfJI57rzSUpJB7luhA/aWmTcnBj4=";
>    };
>  
> -  buildInputs = [ sqlite ];
> +  postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
> +    substituteInPlace CMakeLists.txt \
> +      --replace-fail "if(CMAKE_C_COMPILER_ID MATCHES GNU|^Clang)" "if((CMAKE_C_COMPILER_ID MATCHES GNU|^Clang) AND NOT APPLE)"

> I don't see what's wrong with this.

I mean, could you add a comment above this phase to explain why this line need patching, so that people reading this code in the future don't have to dig into the `libchewing` source to get what it means?
