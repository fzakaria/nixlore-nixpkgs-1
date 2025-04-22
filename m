From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Refactor mas package + update from 1.9.0 release -> 2.1.0 release
Date: Tue, 22 Apr 2025 18:54:40 +0000
Message-ID: <400745.rc2054688206@nixpkgs.nixlore.dev>
In-Reply-To: <400745.patch.30dafa3ae47b@nixpkgs.nixlore.dev>
References: <400745@nixpkgs.nixlore.dev> <400745.patch.30dafa3ae47b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400745#discussion_r2054688206
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/mas/mas-from-src.nix b/pkgs/by-name/ma/mas/mas-from-src.nix
> @@ -0,0 +1,87 @@
> [...]
> +  buildPhase = ''
> +    runHook preBuild
> +
> +    export SSL_CERT_FILE="${cacert}/etc/ssl/certs/ca-certificates.crt"
> +    swift build --configuration release --disable-sandbox --manifest-cache none
> +
> +    runHook postBuild
> +  '';

Nix builds must not access the internet like this; it breaks reproducibility. You’ll have to package this in the manner of other SwiftPM packages in Nixpkgs. I would suggest probably waiting for the Swift upgrade, which @reckenrode is currently working on, since it seems like we’ll need to bump to 2.2.0, which would break the source build here.
