From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pmix_5: init at 5.0.1, {ucx,ucc,openmpi}: add rocm support
Date: Thu, 16 Nov 2023 00:52:43 +0000
Message-ID: <261315.rc1395026831@nixpkgs.nixlore.dev>
In-Reply-To: <261315.patch.0eff748a72c1@nixpkgs.nixlore.dev>
References: <261315@nixpkgs.nixlore.dev> <261315.patch.0eff748a72c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261315#discussion_r1395026831
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openmpi/default.nix b/pkgs/development/libraries/openmpi/default.nix
> @@ -23,6 +26,13 @@ let
>      name = "${cudatoolkit.name}-unsplit";
>      paths = [ cudatoolkit.out cudatoolkit.lib ];
>    };

This should be addressed in a separate commit, but I'll just note that we need to eliminate `cudatoolkit` from here, and somehow reproduce this with `cudaPackages.cuda*`. Otherwise the runtime closure blows up. I also wonder if the `symlinkJoin` is absolutely necessary (also bad for the closure)
