From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.ExtUtilsPkgConfig: fix pkg-config use for cross
Date: Sat, 12 Apr 2025 18:05:46 +0000
Message-ID: <397047.rc2040711104@nixpkgs.nixlore.dev>
In-Reply-To: <397047.patch.c7e1962f7960@nixpkgs.nixlore.dev>
References: <397047@nixpkgs.nixlore.dev> <397047.patch.c7e1962f7960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397047#discussion_r2040711104
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -12665,16 +12665,23 @@ with self;
>        hash = "sha256-u+rO2ZXX2NEM/FGjpaZtpBzrK8BP7cq1DhDmMA6AHG4=";
>      };
>      nativeBuildInputs = [ buildPackages.pkg-config ];

could try changing this to `depsBuildBuild = [ pkg-config ];` if you're interested in cleaning up the dependencies in general.
