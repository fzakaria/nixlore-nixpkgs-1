From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] motif: fix build with clang
Date: Sun, 26 May 2024 09:28:16 +0000
Message-ID: <302635.rc1615141585@nixpkgs.nixlore.dev>
In-Reply-To: <302635.patch.3aeecd86eaed@nixpkgs.nixlore.dev>
References: <302635@nixpkgs.nixlore.dev> <302635.patch.3aeecd86eaed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302635#discussion_r1615141585
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/motif/default.nix b/pkgs/development/libraries/motif/default.nix
> @@ -27,7 +27,7 @@ stdenv.mkDerivation rec {
>    propagatedBuildInputs = [ libXp libXau ];
>  
>    prePatch = lib.optionalString (!demoSupport) ''

Shouldn't this really be postPatch so that patches apply properly?
