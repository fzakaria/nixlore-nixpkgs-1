From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spglib: fix hash
Date: Tue, 16 Jul 2024 19:53:15 +0000
Message-ID: <327727.rc1679993554@nixpkgs.nixlore.dev>
In-Reply-To: <327727.rc1679988758@nixpkgs.nixlore.dev>
References: <327727@nixpkgs.nixlore.dev> <327727.rc1679988758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327727#discussion_r1679993554
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/spglib/default.nix b/pkgs/development/libraries/spglib/default.nix
> @@ -8,7 +8,7 @@ stdenv.mkDerivation rec {
>      owner = "spglib";
>      repo = "spglib";
>      rev = "v${version}";

It's generally better to explicitly mention that it is a tag, else  if there is a branch with the same name in upstream, it would fetch from that instead, creating unstable hashes and unreproducibility.

For this problem particularly though, I am not sure how the hash have changed in a tag, perhaps it was force pushed and recreated?
