From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amber-lang: init at 0.3.1-alpha
Date: Thu, 23 May 2024 06:27:25 +0000
Message-ID: <313774.rc1611070194@nixpkgs.nixlore.dev>
In-Reply-To: <313774.patch.a5a479363d84@nixpkgs.nixlore.dev>
References: <313774@nixpkgs.nixlore.dev> <313774.patch.a5a479363d84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313774#discussion_r1611070194
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/am/amber-lang/package.nix b/pkgs/by-name/am/amber-lang/package.nix
> @@ -0,0 +1,76 @@
> [...]
> +  cargoHash = "sha256-NzcyX/1yeFcI80pNxx/OTkaI82qyQFJW8U0vPbqSU7g=";
> +
> +  nativeBuildInputs = [ bc bash ];
> +  buildInputs = [ makeWrapper ];
> +
> +  preConfigure = ''
> +    substituteInPlace src/compiler.rs \
> +      --replace "/bin/bash" "${bash}/bin/bash"

Although the `${bash}` here is hostPlatform, considering that the compiled binary is also hostPlatform, and we cannot run checkPhase in cross compilation, this is not a big mistake.

btw
```suggestion
      --replace-fail "/bin/bash" "${bash}/bin/bash"
```
