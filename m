From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openbrf: fix build
Date: Fri, 10 Nov 2023 19:26:05 +0000
Message-ID: <266190.rc1389824611@nixpkgs.nixlore.dev>
In-Reply-To: <266190.rc1389791833@nixpkgs.nixlore.dev>
References: <266190@nixpkgs.nixlore.dev> <266190.rc1389791833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266190#discussion_r1389824611
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/openbrf/default.nix b/pkgs/applications/misc/openbrf/default.nix
> @@ -1,6 +1,22 @@
> [...]
> +    };
> +    propagatedBuildInputs = [ ];
> +    installPhase = ''
> +      mkdir -p $out/include
> +      cp -r vcg wrap eigenlib $out/include
> +    '';
> +  });
> +in

so after looking at the code more i started to prefer the 1.0.1 version. this package is header only and the code doesn't use a global include path. eg: includes are include "vcg/.../file.h" "eigenlib/Eigen/xxx.h" so is not going to conflict with the other libraries (QT) used by this package.

if i was a user of this app and could test better i would feel better about the update and patch but i am basically just testing the code by compiling, and making sure the app launches which is poor.
