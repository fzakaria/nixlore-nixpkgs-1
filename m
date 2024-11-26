From: "apraga" <apraga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tiddit: init at 3.6.1
Date: Tue, 26 Nov 2024 21:21:36 +0000
Message-ID: <312995.rc1859240920@nixpkgs.nixlore.dev>
In-Reply-To: <312995.rc1857349525@nixpkgs.nixlore.dev>
References: <312995@nixpkgs.nixlore.dev> <312995.rc1857349525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312995#discussion_r1859240920
X-GitHub-Login: apraga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fe/fermi2/package.nix b/pkgs/by-name/fe/fermi2/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +  installPhase = ''
> +    runHook preInstall
> +
> +    install -Dm755 fermi2 -t $out/bin
> +
> +    runHook postInstall
> +  '';
> +  meta = {

Same here: adding back `    platforms = lib.intersectLists lib.platforms.x86_64 lib.platforms.unix;`
