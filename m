From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.eyeD3: fix cross compilation
Date: Sat, 27 Apr 2024 15:15:34 +0000
Message-ID: <307214.rc1581845477@nixpkgs.nixlore.dev>
In-Reply-To: <307214.patch.63aa2f8e425f@nixpkgs.nixlore.dev>
References: <307214@nixpkgs.nixlore.dev> <307214.patch.63aa2f8e425f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307214#discussion_r1581845477
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/eyed3/default.nix b/pkgs/development/python-modules/eyed3/default.nix
> @@ -30,8 +30,7 @@ buildPythonPackage rec {
>  
>    postInstall = ''
>      for prog in "$out/bin/"*; do
> -      wrapProgram "$prog" --prefix PYTHONPATH : "$PYTHONPATH" \
> -                          --prefix PATH : ${python}/bin
> +      wrapProgram "$prog" --prefix PATH : ${python}/bin

The whole `wrapProgram` can be removed because `{python}/bin` is wrapped by the builder too
