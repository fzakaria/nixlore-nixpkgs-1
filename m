From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] openclonk: fix build
Date: Sat, 03 May 2025 15:20:26 +0000
Message-ID: <403871.rc2072413825@nixpkgs.nixlore.dev>
In-Reply-To: <403871.rc2072411838@nixpkgs.nixlore.dev>
References: <403871@nixpkgs.nixlore.dev> <403871.rc2072411838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403871#discussion_r2072413825
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openclonk/package.nix b/pkgs/by-name/op/openclonk/package.nix
> @@ -51,52 +60,47 @@ stdenv.mkDerivation {
>      })
>    ];
>  
> -  enableParallelInstalling = false;

And it will produce those files in a way that does not break the build? Because it does not, right now. Or asked differently: How can I tell that the files are correct or not?

Also note this:
https://github.com/openclonk/openclonk/blob/db975b4a887883f4413d1ce3181f303d83ee0ab5/CMakeLists.txt#L1597

I was able to make use of that workaround by adding `ninja`. But maybe that's a different thing?
