From: "greg-hellings" <greg-hellings@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pylance: requires C++ protobuf rather than Python
Date: Mon, 21 Oct 2024 03:21:21 +0000
Message-ID: <349950.rc1808052162@nixpkgs.nixlore.dev>
In-Reply-To: <349950.patch.92321fcd6199@nixpkgs.nixlore.dev>
References: <349950@nixpkgs.nixlore.dev> <349950.patch.92321fcd6199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349950#discussion_r1808052162
X-GitHub-Login: greg-hellings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -10254,7 +10254,9 @@ self: super: with self; {
>  
>    pykrakenapi = callPackage ../development/python-modules/pykrakenapi { };
>  
> -  pylance = callPackage ../development/python-modules/pylance { };
> +  pylance = callPackage ../development/python-modules/pylance {
> +    inherit (pkgs) protobuf;
> +  };

Is there a reason to make this explicit here? It doesn't seem to add anything, as protobuf is already in the pylance/default.nix set of arguments.
