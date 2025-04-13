From: "Guider-le-recit" <Guider-le-recit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unreproducible Package: libpinyin due to Berkeley DB uid field in generated index files
Date: Sun, 13 Apr 2025 14:33:27 +0000
Message-ID: <398375.c2799976743@nixpkgs.nixlore.dev>
In-Reply-To: <398375@nixpkgs.nixlore.dev>
References: <398375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/398375#issuecomment-2799976743
X-GitHub-Login: Guider-le-recit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@emilazy suggested using Kyoto Cabinet instead of Berkeley DB, her solution results in the build completing successfully with no more derivation errors.

The fix involves editing ~/nixpkgs/pkgs/by-name/li/libpinyin/package.nix:

1. Modify the function arguments at the top of the file: Remove db, add kyotocabinet.

   Before: { lib, stdenv, ..., db, glib, ... }: 
 |  
   After: { lib, stdenv, ..., kyotocabinet, glib, ... }:

2. Modify buildInputs within stdenv.mkDerivation: Remove db, add kyotocabinet.

3. Add a configureFlags attribute within stdenv.mkDerivation:

   configureFlags = [ "--with-dbm=KyotoCabinet" ];``
