From: "magneticflux-" <magneticflux-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] textidote: init at 0.8.3
Date: Sat, 10 Aug 2024 20:11:29 +0000
Message-ID: <321054.rc1712707140@nixpkgs.nixlore.dev>
In-Reply-To: <321054.rc1712656566@nixpkgs.nixlore.dev>
References: <321054@nixpkgs.nixlore.dev> <321054.rc1712656566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321054#discussion_r1712707140
X-GitHub-Login: magneticflux-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/textidote/package.nix b/pkgs/by-name/te/textidote/package.nix
> @@ -0,0 +1,124 @@
> [...]
> +  # The `.deb` seems to be manually created for every release; there's no script in the repo
> +  installPhase = ''
> +    runHook preInstall
> +
> +    install -Dm644 textidote.jar $out/share/textidote/textidote.jar
> +
> +    mkdir -p $out/bin
> +    makeWrapper ${jdk}/bin/java $out/bin/textidote \

The JRE is no longer packaged separately: https://github.com/NixOS/nixpkgs/issues/79490
