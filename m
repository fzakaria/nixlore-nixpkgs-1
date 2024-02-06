From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ssl-proxy: 0.2.7 -> 0.2.7-unstable-2024-02-05
Date: Tue, 06 Feb 2024 02:13:51 +0000
Message-ID: <286592.rc1479142968@nixpkgs.nixlore.dev>
In-Reply-To: <286592.patch.069c5a74f1c7@nixpkgs.nixlore.dev>
References: <286592@nixpkgs.nixlore.dev> <286592.patch.069c5a74f1c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286592#discussion_r1479142968
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/ssl-proxy/default.nix b/pkgs/tools/networking/ssl-proxy/default.nix
> @@ -4,18 +4,13 @@ buildGoModule rec {
> [...]
>    version = "0.2.7";
>  
> -  src = fetchFromGitHub {
> -    owner = "suyashkumar";
> -    repo = "ssl-proxy";
> -    rev = "v${version}";
> -    hash = "sha256-c9BLdDlkrg1z1QrO+vEAVyPtrV/nQcYlGXFmwfAOSpQ=";
> +  src = builtins.fetchGit {

you should keep using fetchFromGitHub, what was the reason for change ?
