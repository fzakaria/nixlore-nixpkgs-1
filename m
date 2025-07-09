From: "faukah" <faukah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kryoflux: init at 3.50
Date: Wed, 09 Jul 2025 16:16:40 +0000
Message-ID: <423548.rc2195438326@nixpkgs.nixlore.dev>
In-Reply-To: <423548.patch.4a437e33721b@nixpkgs.nixlore.dev>
References: <423548@nixpkgs.nixlore.dev> <423548.patch.4a437e33721b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423548#discussion_r2195438326
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kr/kryoflux/package.nix b/pkgs/by-name/kr/kryoflux/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +    cp dtc/kryoflux-ui.jar $out/share/java
> +    makeWrapper ${jre}/bin/java $out/bin/kryoflux-ui \
> +      --add-flags "-jar $out/share/java/kryoflux-ui.jar" \
> +      --set PATH "$out/bin"
> +    tar -C $out -xf dtc/${stdenv.hostPlatform.linuxArch}/kryoflux-dtc*.tar.gz \
> +      --strip-components=1 \
> +      --wildcards '*/bin/*' '*/lib/*' '*/share/*'
> +  '';

needs `runHook preInstall` and `runHook postInstall`.
