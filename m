From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjdk22: add updateScript
Date: Sun, 26 May 2024 15:41:10 +0000
Message-ID: <306616.rc1615240302@nixpkgs.nixlore.dev>
In-Reply-To: <306616.patch.3c4938ddd2e3@nixpkgs.nixlore.dev>
References: <306616@nixpkgs.nixlore.dev> <306616.patch.3c4938ddd2e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306616#discussion_r1615240302
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/openjdk/22.nix b/pkgs/development/compilers/openjdk/22.nix
> @@ -1,74 +1,89 @@
> [...]
> +  # Java version format:
> +  # $FEATURE.$INTERIM.$UPDATE.$PATCH
> +  # See
> +  # https://openjdk.org/jeps/223
> +  # https://docs.oracle.com/en/java/javase/22/docs/api/java.base/java/lang/Runtime.Version.html
> +
> +  featureVersion = "22";
> +  info = builtins.getAttr featureVersion (builtins.fromJSON (builtins.readFile ./info.json));

There should be a libs function to read json in one function
