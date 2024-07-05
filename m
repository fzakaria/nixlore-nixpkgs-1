From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] undollar: migrate from nodePackages
Date: Fri, 05 Jul 2024 17:57:05 +0000
Message-ID: <323303.rc1667031879@nixpkgs.nixlore.dev>
In-Reply-To: <323303.rc1660320477@nixpkgs.nixlore.dev>
References: <323303@nixpkgs.nixlore.dev> <323303.rc1660320477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323303#discussion_r1667031879
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/undollar/package.nix b/pkgs/by-name/un/undollar/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +  };
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    mv undollar.js $out/bin/$
> +    substituteInPlace $out/bin/$ \
> +      --replace-fail "/usr/bin/env node" "${lib.getExe nodejs}"
> +  '';

Fixed
