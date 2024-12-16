From: "lucc" <lucc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.standard-mailcap: init at 3.13.0
Date: Mon, 16 Dec 2024 07:37:02 +0000
Message-ID: <365443.rc1886308600@nixpkgs.nixlore.dev>
In-Reply-To: <365443.rc1885900209@nixpkgs.nixlore.dev>
References: <365443@nixpkgs.nixlore.dev> <365443.rc1885900209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365443#discussion_r1886308600
X-GitHub-Login: lucc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/standard-mailcap/default.nix b/pkgs/development/python-modules/standard-mailcap/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  lib,
> +  setuptools,
> +}:
> +buildPythonPackage rec {
> +  pname = "standard_mailcap";
> +  version = "3.13.0";
> +  disabled = pythonOlder "3.13";
> +  src = fetchPypi {

I tried this and it looks much more complicated to me.
With fetchPypi I have
~~~nix
src = fetchPypi {
  pname = "standard_mailcap";
  inherit version;
  hash = "sha256-Ge15VdvqzLNei7BbK1RDzlXB+TKoy+elwT1C+dtPSZo=";
};
~~~
whereas with fetchFromGitHub I have
~~~nix
src = fetchFromGitHub {
  owner = "youknowone";
  repo = "python-deadlib";
  tag = "v3.13.0";
  hash = "sha256-9mtQi5ufxP6xRonTrFC3oWFpWLbJraAmdQYozP3evgc=";
  sparseCheckout = [ "mailcap" ];
};
preBuild = "cd mailcap";
~~~

Just to be absolutely sure: fetchFromGtHub is still preferred in this situation?
