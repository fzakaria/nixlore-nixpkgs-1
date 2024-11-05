From: "nathanregner" <nathanregner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mvnd: init at 1.0.2
Date: Tue, 05 Nov 2024 00:41:09 +0000
Message-ID: <337151.rc1828576731@nixpkgs.nixlore.dev>
In-Reply-To: <337151.rc1827047514@nixpkgs.nixlore.dev>
References: <337151@nixpkgs.nixlore.dev> <337151.rc1827047514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337151#discussion_r1828576731
X-GitHub-Login: nathanregner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mv/mvnd/package.nix b/pkgs/by-name/mv/mvnd/package.nix
> @@ -0,0 +1,96 @@
> [...]
> +    owner = "apache";
> +    repo = "maven-mvnd";
> +    rev = version;
> +    fetchSubmodules = false;
> +    sha256 = "sha256-c1jD7m4cOdPWQEoaUMcNap2zvvX7H9VaWQv8JSgAnRU=";
> +  };
> +
> +  mvnJdk = graalvmCEPackages.graalvm-ce;

Good question. This package requires access to the graalvm `native-image` executable at buildtime, which is provided by this package/attr combination.

Now that you point it out, setting `JAVA_HOME` below should be completely unnecessary. I think it's safe to assume that anyone using maven already has java installed :smile:
