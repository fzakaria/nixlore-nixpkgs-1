From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lief: fix darwin support
Date: Tue, 31 Oct 2023 13:39:59 +0000
Message-ID: <264586.rc1377604045@nixpkgs.nixlore.dev>
In-Reply-To: <264586.patch.201aeaabb4a2@nixpkgs.nixlore.dev>
References: <264586@nixpkgs.nixlore.dev> <264586.patch.201aeaabb4a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264586#discussion_r1377604045
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/lief/default.nix b/pkgs/development/libraries/lief/default.nix
> @@ -33,14 +33,16 @@ stdenv.mkDerivation rec {
>      python
>    ];
>  
> +  CXXFLAGS = lib.optional stdenv.isDarwin [ "-faligned-allocation" "-fno-aligned-new" "-fvisibility=hidden" ];

```suggestion
  env.CXXFLAGS = toString (lib.optional stdenv.isDarwin [ "-faligned-allocation" "-fno-aligned-new" "-fvisibility=hidden" ]);
```
