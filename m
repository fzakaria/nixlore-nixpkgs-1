From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rpcs3: add `USE_SDL` and `USE_DISCORD_RPC` flags
Date: Thu, 15 Feb 2024 14:08:02 +0000
Message-ID: <288890.rc1491064510@nixpkgs.nixlore.dev>
In-Reply-To: <288890.patch.e468e3b9e297@nixpkgs.nixlore.dev>
References: <288890@nixpkgs.nixlore.dev> <288890.patch.e468e3b9e297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288890#discussion_r1491064510
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rp/rpcs3/package.nix b/pkgs/by-name/rp/rpcs3/package.nix
> @@ -72,19 +73,21 @@ stdenv.mkDerivation {
>      "-DUSE_SYSTEM_PUGIXML=ON"
>      "-DUSE_SYSTEM_FLATBUFFERS=ON"
>      "-DUSE_SYSTEM_SDL=ON"
> +    "-DUSE_SDL=ON"

Well, since we are here, what about converting everything to


```suggestion
    (lib.cmakeBool "USE_SDL" true) 
```

?
