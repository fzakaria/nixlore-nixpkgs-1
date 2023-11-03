From: "proux01" <proux01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coqPackages.mathcomp: 1.17.0 -> 1.18.0
Date: Fri, 03 Nov 2023 10:33:25 +0000
Message-ID: <265046.rc1381463184@nixpkgs.nixlore.dev>
In-Reply-To: <265046.rc1381177864@nixpkgs.nixlore.dev>
References: <265046@nixpkgs.nixlore.dev> <265046.rc1381177864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265046#discussion_r1381463184
X-GitHub-Login: proux01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/coq-modules/graph-theory/default.nix b/pkgs/development/coq-modules/graph-theory/default.nix
> @@ -1,21 +1,25 @@
> [...]
> -  defaultVersion = with lib.versions; lib.switch coq.coq-version [
> -    { case = range "8.14" "8.16"; out = "0.9.1"; }
> -    { case = range "8.12" "8.12"; out = "0.9"; }
> +  defaultVersion = with lib.versions; lib.switch [ coq.coq-version mathcomp.version ] [
> +    { cases = [ (isGe "8.16") (range "2.0.0" "2.1.0") ]; out = "0.9.3"; }
> +    { cases = [ (range "8.14" "8.18") (range "1.13.0" "1.18.0") ]; out = "0.9.2"; }
> +    { cases = [ (range "8.14" "8.16") (range "1.13.0" "1.14.0") ]; out = "0.9.1"; }
> +    { cases = [ (range "8.12" "8.13") "1.12.0" ]; out = "0.9"; }

Are you sure this works? OPAM only lists 1.12 and the release messages on https://github.com/coq-community/graph-theory/releases reads:
* 0.9: "This release is compatible with mathcomp-1.12"
* 0.9.1: "This is a maintenance release for mathcomp-1.13 and mathcomp 1.14."
