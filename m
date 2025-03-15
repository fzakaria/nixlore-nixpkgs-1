From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librime-qjs: init at 0-unstable-2025-03-14
Date: Sat, 15 Mar 2025 19:15:48 +0000
Message-ID: <390095.rc1997243229@nixpkgs.nixlore.dev>
In-Reply-To: <390095.patch.6ed8345b27dc@nixpkgs.nixlore.dev>
References: <390095@nixpkgs.nixlore.dev> <390095.patch.6ed8345b27dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390095#discussion_r1997243229
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/librime-qjs/package.nix b/pkgs/by-name/li/librime-qjs/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +    install --mode=644 --verbose --target-directory=$out CMakeLists.txt LICENSE readme.md
> +
> +    runHook postInstall
> +  '';
> +
> +  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
> +
> +  meta = with lib; {

remove with lib; as it increases eval times
