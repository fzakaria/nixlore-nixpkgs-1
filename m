From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inja: init at 3.4.0
Date: Tue, 21 May 2024 08:29:29 +0000
Message-ID: <312868.rc1607878173@nixpkgs.nixlore.dev>
In-Reply-To: <312868.patch.df10ead06527@nixpkgs.nixlore.dev>
References: <312868@nixpkgs.nixlore.dev> <312868.patch.df10ead06527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312868#discussion_r1607878173
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/inja/package.nix b/pkgs/by-name/in/inja/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +  checkInputs = [ doctest ];
> +  doCheck = true;
> +
> +  passthru.tests = {
> +    simple-cmake = callPackage ./simple-cmake-test { };
> +  };
> +
> +  meta = with lib; {

[Avoid `with lib;`](https://github.com/NixOS/nixpkgs/issues/208242)
