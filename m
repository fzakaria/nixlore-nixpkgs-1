From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jami: 20231201.0 -> 20240430.0
Date: Tue, 07 May 2024 14:53:36 +0000
Message-ID: <305983.rc1592631795@nixpkgs.nixlore.dev>
In-Reply-To: <305983.rc1592533540@nixpkgs.nixlore.dev>
References: <305983@nixpkgs.nixlore.dev> <305983.rc1592533540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305983#discussion_r1592631795
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/jami/default.nix b/pkgs/applications/networking/instant-messengers/jami/default.nix
> @@ -59,59 +60,84 @@
> [...]
> -    });
> +    buildInputs = old.buildInputs ++ [ gnutls ];
> +  });
>  
> -  opendht-jami = opendht.override {
> +  opendht-jami = (opendht.overrideAttrs {
> +    patches = [
> +      (fetchpatch {

It's just a not released commit in upstream repo. Is that preferred to use an unstable version?
