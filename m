From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libdbiDrivers: take upstream patch to prevent Gnucash buffer overflow triggered by glibc 2.38 fortification
Date: Mon, 18 Mar 2024 14:22:30 +0000
Message-ID: <296541.rc1528664078@nixpkgs.nixlore.dev>
In-Reply-To: <296541.patch.367912953c38@nixpkgs.nixlore.dev>
References: <296541@nixpkgs.nixlore.dev> <296541.patch.367912953c38@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296541#discussion_r1528664078
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libdbi-drivers/default.nix b/pkgs/development/libraries/libdbi-drivers/default.nix
> @@ -16,6 +16,10 @@ stdenv.mkDerivation rec {
>  
>    buildInputs = [ libdbi sqlite postgresql ] ++ lib.optional (libmysqlclient != null) libmysqlclient;
>  
> +  patches = [

I suppose this can't be `fetchpatch` ed.
Can you include a comment with the origin URL?
