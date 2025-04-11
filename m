From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] desktoppr: init at 0.5
Date: Fri, 11 Apr 2025 20:52:19 +0000
Message-ID: <397284.rc2040284066@nixpkgs.nixlore.dev>
In-Reply-To: <397284.patch.c14fae8ce3cc@nixpkgs.nixlore.dev>
References: <397284@nixpkgs.nixlore.dev> <397284.patch.c14fae8ce3cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397284#discussion_r2040284066
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/desktoppr/package.nix b/pkgs/by-name/de/desktoppr/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +  nativeBuildInputs = [
> +    swift
> +    swiftpm
> +  ];
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp $(swiftpmBinPath)/desktoppr $out/bin/

Use `install -Dm755` 

add runHook {pre,post}Install as well
