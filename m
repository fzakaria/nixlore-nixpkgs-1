From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mympd: fix cross build
Date: Thu, 30 Jan 2025 18:57:00 +0000
Message-ID: <377747.rc1936134322@nixpkgs.nixlore.dev>
In-Reply-To: <377747.rc1935187712@nixpkgs.nixlore.dev>
References: <377747@nixpkgs.nixlore.dev> <377747.rc1935187712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377747#discussion_r1936134322
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/my/mympd/package.nix b/pkgs/by-name/my/mympd/package.nix
> @@ -33,6 +33,7 @@ stdenv.mkDerivation (finalAttrs: {
>      gzip
>      perl
>      jq
> +    lua5_3 # luac is needed for cross builds

Removing lua5_3 from buildInputs would just disable lua scripts support
```
% ldd $(nix build nixpkgs#mympd --print-out-paths)/bin/mympd | grep lua
        liblua.so.5.3 => /nix/store/1vmr66rr25djic4k8j2cx61l511f9hhx-lua-5.3.6/lib/liblua.so.5.3 (0x00007fa632ea0000)
```
https://jcorporation.github.io/myMPD/050-scripting/
