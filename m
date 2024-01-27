From: "TheBrainScrambler" <TheBrainScrambler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] igir: use autoPatchelfHook
Date: Sat, 27 Jan 2024 10:06:25 +0000
Message-ID: <279842.rc1468435711@nixpkgs.nixlore.dev>
In-Reply-To: <279842.rc1468028184@nixpkgs.nixlore.dev>
References: <279842@nixpkgs.nixlore.dev> <279842.rc1468028184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279842#discussion_r1468435711
X-GitHub-Login: TheBrainScrambler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ig/igir/package.nix b/pkgs/by-name/ig/igir/package.nix
> @@ -21,6 +26,14 @@ buildNpmPackage rec {
> [...]
>    '';
>  
> +  nativeBuildInputs = [ autoPatchelfHook ];
> +
> +  buildInputs = [ stdenv.cc.cc.lib ];
> +
> +  # from lib/node_modules/igir/node_modules/@node-rs/crc32-linux-x64-musl/crc32.linux-x64-musl.node
> +  # I don't know what "crc32.linux-x64-musl.node" is

Ah ok, I've changed it to say that it's irrelevant for us
