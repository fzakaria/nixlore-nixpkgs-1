From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coqPackages.mathcomp: 1.17.0 -> 1.18.0
Date: Thu, 02 Nov 2023 16:38:29 +0000
Message-ID: <265046.rc1380445287@nixpkgs.nixlore.dev>
In-Reply-To: <265046.patch.94fc77f7961c@nixpkgs.nixlore.dev>
References: <265046@nixpkgs.nixlore.dev> <265046.patch.94fc77f7961c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265046#discussion_r1380445287
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/coq-modules/mathcomp/default.nix b/pkgs/development/coq-modules/mathcomp/default.nix
> @@ -19,9 +19,10 @@ let
>    owner = "math-comp";
>    withDoc = single && (args.withDoc or false);
>    defaultVersion = with versions; lib.switch coq.coq-version [
> -      { case = isGe "8.15"; out = "1.17.0"; }
> +      { case = isGe "8.16"; out = "1.18.0"; }
>        { case = range "8.16" "8.18"; out = "2.1.0"; }
>        { case = range "8.16" "8.18"; out = "2.0.0"; }
> +      { case = range "8.15" "8.18"; out = "1.17.0"; }

I think that this line should be moved two lines up.
