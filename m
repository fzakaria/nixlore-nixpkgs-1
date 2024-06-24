From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cq: init at 2024.06.24-12.10
Date: Mon, 24 Jun 2024 08:17:09 +0000
Message-ID: <321821.rc1650552129@nixpkgs.nixlore.dev>
In-Reply-To: <321821.rc1650060918@nixpkgs.nixlore.dev>
References: <321821@nixpkgs.nixlore.dev> <321821.rc1650060918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321821#discussion_r1650552129
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cq/cq/package.nix b/pkgs/by-name/cq/cq/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +    hash = "sha256-Ir4IrUucouKz3gPPrpCigyb+utE8t0I1Hzb/Rb88haM=";
> +  };
> +
> +  graalvmDrv = graalvmCEPackages.graalvm-ce;
> +
> +  executable = "cq";
> +
> +  extraNativeImageBuildArgs = [

We don't have any helpers on nixpkgs to build a clojure application from source, for now the common approach for clojure (and many other jvm applications), is to use the prebuilt uberjar. 
If you want to build cq without relaying on the prebuilt jar, you could use https://github.com/jlesquembre/clj-nix (I'm the author).
