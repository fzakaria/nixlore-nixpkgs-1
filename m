From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qutebrowser: don't use distutils
Date: Fri, 12 Jul 2024 21:22:13 +0000
Message-ID: <326607.rc1676471815@nixpkgs.nixlore.dev>
In-Reply-To: <326607.patch.da062e0e15d2@nixpkgs.nixlore.dev>
References: <326607@nixpkgs.nixlore.dev> <326607.patch.da062e0e15d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326607#discussion_r1676471815
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/qutebrowser/default.nix b/pkgs/applications/networking/browsers/qutebrowser/default.nix
> @@ -43,15 +43,17 @@ python3.pkgs.buildPythonApplication {
>    buildInputs = [
>      qtbase
>      glib-networking
> +  ] ++ lib.optionals stdenv.isLinux [

did you actually test that it doesn't break the package? It was too long ago to rely soley on my memory so I'll have to try it.
