From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] redlib: init at 0.31.0
Date: Fri, 01 Mar 2024 20:24:31 +0000
Message-ID: <292645.rc1509496032@nixpkgs.nixlore.dev>
In-Reply-To: <292645.rc1509478138@nixpkgs.nixlore.dev>
References: <292645@nixpkgs.nixlore.dev> <292645.rc1509478138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292645#discussion_r1509496032
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -12564,6 +12564,10 @@ with pkgs;
>  
>    redir = callPackage ../tools/networking/redir { };
>  
> +  redlib = callPackage ../by-name/re/redlib/package.nix {
> +    inherit (darwin.apple_sdk.frameworks) Security;

But `darwin` is in its args. I assume in `by-name` we should avoid using arbitrary callPackage function when possible.
