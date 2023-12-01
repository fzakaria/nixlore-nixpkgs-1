From: "Lukas-Heiligenbrunner" <Lukas-Heiligenbrunner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] resources: init at 1.2.1
Date: Fri, 01 Dec 2023 18:53:23 +0000
Message-ID: <270250.rc1412466483@nixpkgs.nixlore.dev>
In-Reply-To: <270250.rc1410802644@nixpkgs.nixlore.dev>
References: <270250@nixpkgs.nixlore.dev> <270250.rc1410802644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270250#discussion_r1412466483
X-GitHub-Login: Lukas-Heiligenbrunner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/resources/package.nix b/pkgs/by-name/re/resources/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +    repo = "resources";
> +    rev = "refs/tags/v${finalAttrs.version}";
> +    hash = "sha256-OVz1vsmOtH/5sEuyl2BfDqG2/9D1HGtHA0FtPntKQT0=";
> +  };
> +
> +  cargoDeps = rustPlatform.fetchCargoTarball {
> +    inherit (finalAttrs) src;
> +    name = "${finalAttrs.pname}-${finalAttrs.version}";

Ok, thanks, but in the referenced issue it is only mentioned that it is bad practice to use pname for the git repo name of the application which is understandable. 
If I am correct the name attribute in the fetchCargoTarball function is just the name of the fetched tarball, right? 
Why does this name matter that much at all?
