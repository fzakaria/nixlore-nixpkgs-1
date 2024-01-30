From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minizincide: 2.5.5 -> 2.8.2
Date: Tue, 30 Jan 2024 12:38:58 +0000
Message-ID: <284990.rc1471141814@nixpkgs.nixlore.dev>
In-Reply-To: <284990.patch.b2c07d4a3487@nixpkgs.nixlore.dev>
References: <284990@nixpkgs.nixlore.dev> <284990.patch.b2c07d4a3487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284990#discussion_r1471141814
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/minizinc/ide.nix b/pkgs/development/tools/minizinc/ide.nix
> @@ -1,26 +1,29 @@
> [...]
> +    sha256 = "sha256-3L/hulNI7e2wE9gMt2h3mS0ubHZ4kcVpwALCmWQtv7A=";
>      fetchSubmodules = true;
>    };
>  
> -  nativeBuildInputs = [ qmake ];
> -  buildInputs = [ qtbase qtwebengine qtwebkit ];
> +  nativeBuildInputs = [ qt6.qmake makeWrapper ];
> +  buildInputs = [ qt6.qtbase qt6.qtwebsockets ] ++ lib.optionals stdenv.isDarwin [ Cocoa ];

```suggestion
  buildInputs = [ qtbase qtwebsockets ] ++ lib.optionals stdenv.isDarwin [ Cocoa ];
```
