From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] styluslabs-write: init at 2024-10-12
Date: Tue, 08 Oct 2024 05:08:13 +0000
Message-ID: <346463.rc1791200322@nixpkgs.nixlore.dev>
In-Reply-To: <346463.r2353384650@nixpkgs.nixlore.dev>
References: <346463@nixpkgs.nixlore.dev> <346463.r2353384650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346463#discussion_r1791200322
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/styluslabs-write3/package.nix b/pkgs/by-name/st/styluslabs-write3/package.nix
> @@ -0,0 +1,112 @@
> [...]
> +  };
> +
> +  installPhase = ''
> +    runHook preInstall
> +    cd ..
> +    install -m555 -D syncscribble/Release/Write $out/libexec/Write3
> +    install -m444 -D scribbleres/Intro.svg $out/libexec/
> +    ln -s ${roboto}/share/fonts/truetype/Roboto-Regular.ttf $out/libexec/Roboto-Regular.ttf

These do not belong in libexec, they're not executables. The primary executable also does not belong there but I assume you did this because it looks for these two assets relative to its own path?

If so, this would be one of those rare cases where putting stuff into `opt/` would make sense.
