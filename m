From: "McSinyx" <McSinyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.markdownify: fix build
Date: Wed, 06 Nov 2024 07:15:43 +0000
Message-ID: <353872.rc1830497139@nixpkgs.nixlore.dev>
In-Reply-To: <353872.rc1830391659@nixpkgs.nixlore.dev>
References: <353872@nixpkgs.nixlore.dev> <353872.rc1830391659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353872#discussion_r1830497139
X-GitHub-Login: McSinyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/markdownify/default.nix b/pkgs/development/python-modules/markdownify/default.nix
> @@ -17,9 +17,11 @@ buildPythonPackage rec {
> [...]
>  
> -  src = fetchPypi {
> -    inherit pname version;
> -    hash = "sha256-qyV/nmvUB1EYgoooydAvikv+t0IfVYg0qnmy3+syoJg=";
> +  src = fetchFromGitHub {
> +    owner = "matthewwithanm";
> +    repo = "python-markdownify";
> +    rev = "refs/tags/${version}";

Isn't the checksum there to handle such case?  IMHO this is just an obfuscation hurting readability, nothing prevents a branch from being named refs/tags/0.13.1 either.
