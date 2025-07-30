From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gefyra: init at 2.3.1
Date: Wed, 30 Jul 2025 12:10:48 +0000
Message-ID: <400103.rc2242433082@nixpkgs.nixlore.dev>
In-Reply-To: <400103.patch.b3383412b09e@nixpkgs.nixlore.dev>
References: <400103@nixpkgs.nixlore.dev> <400103.patch.b3383412b09e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400103#discussion_r2242433082
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/gefyra/package.nix b/pkgs/by-name/ge/gefyra/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +    mkdir -p $out/bin
> +    install -Dm755 gefyra "$out/bin/gefyra"
> +    wrapProgram $out/bin/gefyra \

wrap program should go in postInstall
