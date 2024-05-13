From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rrdtool: do not autoreconf, split outputs, add tests and metadata
Date: Mon, 13 May 2024 08:31:30 +0000
Message-ID: <279865.rc1598080047@nixpkgs.nixlore.dev>
In-Reply-To: <279865.rc1597738288@nixpkgs.nixlore.dev>
References: <279865@nixpkgs.nixlore.dev> <279865.rc1597738288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279865#discussion_r1598080047
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rr/rrdtool/package.nix b/pkgs/by-name/rr/rrdtool/package.nix
> @@ -11,23 +10,20 @@
> [...]
> +  outputs = [ "out" "dev" "doc" ];
>  
> -  src = fetchFromGitHub {
> -    owner = "oetiker";
> -    repo = "rrdtool-1.x";
> -    rev = "v${version}";
> -    hash = "sha256-a+AxU1+YpkGoFs1Iu/CHAEZ4XIkWs7Vsnr6RcfXzsBE=";
> +  src = fetchurl {

Fine. The checkout works without autoreconf anyway.
