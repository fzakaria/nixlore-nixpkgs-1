From: "siriobalmelli" <siriobalmelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocksdb: fix broken darwin build
Date: Wed, 10 Jul 2024 19:53:28 +0000
Message-ID: <325615.rc1672859265@nixpkgs.nixlore.dev>
In-Reply-To: <325615.rc1672512939@nixpkgs.nixlore.dev>
References: <325615@nixpkgs.nixlore.dev> <325615.rc1672512939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325615#discussion_r1672859265
X-GitHub-Login: siriobalmelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/rocksdb/default.nix b/pkgs/development/libraries/rocksdb/default.nix
> @@ -28,7 +28,7 @@ stdenv.mkDerivation (finalAttrs: {
>      hash = "sha256-bTUzh7ch14TDcm6GkfhA5I/qUVmUm+RE5d2HMZ3zaNc=";
>    };
>  
> -  patches = [ ./fix-findliburing.patch ];
> +  patches = lib.optional (lib.versionAtLeast "6.29.3" finalAttrs.version && enableLiburing) ./fix-findliburing.patch;

Ok, gotcha. Respun.
