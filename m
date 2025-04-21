From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] kraken2: init at 2.1.5
Date: Mon, 21 Apr 2025 07:51:05 +0000
Message-ID: <400460.rc2052093798@nixpkgs.nixlore.dev>
In-Reply-To: <400460.r2780746207@nixpkgs.nixlore.dev>
References: <400460@nixpkgs.nixlore.dev> <400460.r2780746207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400460#discussion_r2052093798
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kr/kraken2/package.nix b/pkgs/by-name/kr/kraken2/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +    # Assuming the install_kraken2.sh script needs to be patched or added (Linux)
> +    patchShebangs ./install_kraken2.sh
> +  '';
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    ./install_kraken2.sh $out/bin
> +  '';

The repo already has a Makefile, have you tried building with it instead of the script? Because, since you haven't overriden `buildPhase`, it's gonna be executed. You might wanna specify smth like this instead: https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/applications/terminal-emulators/st/default.nix#L67.

Also, when overriding the entire phase, make sure to leave `runHook preInstall` and `runHook postInstall` in the beginning and in the end, without them it'll be impossible to add extra build steps.
