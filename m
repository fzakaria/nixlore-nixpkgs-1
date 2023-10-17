From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib: CA fixes
Date: Tue, 17 Oct 2023 06:04:42 +0000
Message-ID: <261571.rc1361548102@nixpkgs.nixlore.dev>
In-Reply-To: <261571.patch.7fdddacda8b9@nixpkgs.nixlore.dev>
References: <261571@nixpkgs.nixlore.dev> <261571.patch.7fdddacda8b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261571#discussion_r1361548102
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -498,7 +498,7 @@ rec {
>        name = "pathInStore";
>        description = "path in the Nix store";
>        descriptionClass = "noun";
> -      check = x: isStringLike x && builtins.match "${builtins.storeDir}/[^.].*" (toString x) != null;
> +      check = x: (isStringLike x && builtins.match "${builtins.storeDir}/[^.].*" (toString x) != null) || lib.isDerivation x;

Regex for here is a bit more complicated so help needed

Here's a tester https://regex101.com/r/gnF7RQ/1
