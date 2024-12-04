From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] 010editor: init at 15.0.1
Date: Wed, 04 Dec 2024 11:43:24 +0000
Message-ID: <331313.rc1869324759@nixpkgs.nixlore.dev>
In-Reply-To: <331313.patch.f4be7b83f154@nixpkgs.nixlore.dev>
References: <331313@nixpkgs.nixlore.dev> <331313.patch.f4be7b83f154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331313#discussion_r1869324759
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/_0/_010editor/package.nix b/pkgs/by-name/_0/_010editor/package.nix
> @@ -0,0 +1,114 @@
> [...]
> +      autoPatchelfHook
> +      makeWrapper
> +      qt5.wrapQtAppsHook
> +      stdenv.cc.cc
> +    ]
> +    ++ lib.optionals stdenv.isDarwin [ undmg ];
> +
> +  buildInputs = lib.optionals stdenv.isLinux [

```suggestion
    lib.optionals stdenv.hostPlatform.isLinux [
      autoPatchelfHook
      makeWrapper
      qt5.wrapQtAppsHook
      stdenv.cc.cc
    ]
    ++ lib.optionals stdenv.hostPlatform.isDarwin [ undmg ];

  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
```
Same below.
