From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] eiffelstudio: init at 25.02.98732
Date: Sat, 05 Jul 2025 03:39:22 +0000
Message-ID: <422556.rc2186500521@nixpkgs.nixlore.dev>
In-Reply-To: <422556.patch.bcb6670f5c1c@nixpkgs.nixlore.dev>
References: <422556@nixpkgs.nixlore.dev> <422556.patch.bcb6670f5c1c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422556#discussion_r2186500521
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ei/eiffelstudio/package.nix b/pkgs/by-name/ei/eiffelstudio/package.nix
> @@ -0,0 +1,125 @@
> [...]
> +  installPhase = ''
> +    runHook preInstall
> +    mkdir -p $out/opt
> +
> +    cp -r Eiffel_${lib.versions.majorMinor version} $out/opt
> +    install -Dm444 packaging/logo.png $out/share/icons/estudio.png
> +
> +    makeWrapper $out/opt/Eiffel_${lib.versions.majorMinor version}/studio/spec/${platformName}/bin/ec $out/bin/ec --set ISE_EIFFEL $out/opt/Eiffel_${lib.versions.majorMinor version} --set ISE_PLATFORM ${platformName}

Please use some line breaks here
