From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clatd: init at 1.6
Date: Thu, 18 Apr 2024 05:09:10 +0000
Message-ID: <304477.rc1569983628@nixpkgs.nixlore.dev>
In-Reply-To: <304477.rc1569215026@nixpkgs.nixlore.dev>
References: <304477@nixpkgs.nixlore.dev> <304477.rc1569215026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304477#discussion_r1569983628
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clatd/package.nix b/pkgs/by-name/cl/clatd/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +  dontBuild = true;
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    install -Dm0755 --target-directory=$out/bin clatd
> +    patchShebangs $out/bin/clatd
> +    wrapProgram $out/bin/clatd \

Changed to use upstream Makeflie and move our logic to postFixup, thanks!
