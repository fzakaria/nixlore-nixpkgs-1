From: "Shados" <Shados@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.pastedeploy: 3.0.1 -> 3.1
Date: Tue, 17 Dec 2024 11:48:13 +0000
Message-ID: <341434.rc1888384187@nixpkgs.nixlore.dev>
In-Reply-To: <341434.patch.b2d96f2c1d36@nixpkgs.nixlore.dev>
References: <341434@nixpkgs.nixlore.dev> <341434.patch.b2d96f2c1d36@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341434#discussion_r1888384187
X-GitHub-Login: Shados
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pastedeploy/default.nix b/pkgs/development/python-modules/pastedeploy/default.nix
> @@ -4,27 +4,30 @@
> [...]
>    disabled = pythonOlder "3.7";
>  
>    src = fetchFromGitHub {
>      owner = "Pylons";
> -    repo = pname;
> +    repo = "pastedeploy";
>      rev = "refs/tags/${version}";
>      hash = "sha256-8MNeOcYPEYAfghZN/K/1v/tAAdgz/fCvuVnBoru+81Q=";

@anthonyroussel you didn't update the hash for the new version (which also means you built and tested against the old version's source, which happened to be in your local store as a fixed-output derivation).
