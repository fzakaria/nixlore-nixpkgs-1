From: "kahlstrm" <kahlstrm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] microsoft-identity-broker: fix runtime link errors, add sensible JVM memory & GC-options
Date: Sun, 01 Jun 2025 20:02:25 +0000
Message-ID: <413017.rc2119530377@nixpkgs.nixlore.dev>
In-Reply-To: <413017.patch.93d8438cf273@nixpkgs.nixlore.dev>
References: <413017@nixpkgs.nixlore.dev> <413017.patch.93d8438cf273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413017#discussion_r2119530377
X-GitHub-Login: kahlstrm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/microsoft-identity-broker/package.nix b/pkgs/by-name/mi/microsoft-identity-broker/package.nix
> @@ -60,13 +53,18 @@ stdenv.mkDerivation rec {
> [...]
>        --add-flags "-verbose" \
> +      --add-flags "com.microsoft.identity.broker.service.IdentityBrokerService"
> +
> +    makeWrapper ${openjdk11}/bin/java $out/bin/microsoft-identity-device-broker \
> +      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath buildInputs}" \
>        --add-flags "-classpath $classpath" \
> -      --add-flags "com.microsoft.identity.broker.service.DeviceBrokerService" \
> -      --add-flags "save"

This (the `save` argument) I removed as the original package doesn't seem to have this argument passed in to `microsoft-identity-device-broker` either.
