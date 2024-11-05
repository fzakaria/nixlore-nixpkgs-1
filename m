From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] unblob: init at 25.1.8
Date: Tue, 05 Nov 2024 23:19:22 +0000
Message-ID: <345554.rc1830200559@nixpkgs.nixlore.dev>
In-Reply-To: <345554.rc1795187926@nixpkgs.nixlore.dev>
References: <345554@nixpkgs.nixlore.dev> <345554.rc1795187926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345554#discussion_r1830200559
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/unblob/package.nix b/pkgs/by-name/un/unblob/package.nix
> @@ -0,0 +1,103 @@
> [...]
> +
> +  makeWrapperArgs = [
> +    "--prefix PATH : ${lib.makeBinPath runtimeDeps}"
> +  ];
> +
> +  doCheck = false;
> +  passthru = {
> +    tests.pytest = callPackage ./tests.nix { };

I don't know who wrote this but for pythonPackages we run python tests inside the normal build and only move them out if they cause an infinite recursion because otherwise they are not run when doing python updates to related packages and the failures might not be catched.
