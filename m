From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mapserver: add a passthru.updateScript and update to 8.2.2
Date: Tue, 08 Oct 2024 07:32:48 +0000
Message-ID: <344208.rc1791351413@nixpkgs.nixlore.dev>
In-Reply-To: <344208.rc1791336430@nixpkgs.nixlore.dev>
References: <344208@nixpkgs.nixlore.dev> <344208.rc1791336430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344208#discussion_r1791351413
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/mapserver/package.nix b/pkgs/by-name/ma/mapserver/package.nix
> @@ -81,6 +84,16 @@ stdenv.mkDerivation rec {
> [...]
>  
> +  passthru.updateScript = writeScript "update.sh" ''
> +     #! ${stdenv.shell}
> +     set -o errexit
> +     set -x
> +     # mapserver tags are: rel-MAJOR-MINOR-PATCH
> +     # occasionnally, there are rel-MAJOR-MINOR-PATCH-betaN
> +     version=$(${common-updater-scripts}/bin/list-git-tags --url=https://github.com/mapserver/mapserver | sed -E -n  "s/rel-([0-9])+-([0-9])+-([0-9])+$/\1.\2.\3/p" | sort --version-sort --reverse | head -n1)

I get incorrect version value when testing update using

```
nix run github:Mic92/nix-update -- mapserver
```

dashes instead of dots.
```
git diff

@@ -33,7 +32,7 @@

 stdenv.mkDerivation rec {
   pname = "mapserver";
-  version = "8.2.2";
+  version = "8-2-2";

   src = fetchFromGitHub {
     owner = "MapServer";
```
