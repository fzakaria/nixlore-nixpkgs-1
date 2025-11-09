From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] azure-sdk-for-cpp: init at various versions
Date: Sun, 09 Nov 2025 12:29:47 +0000
Message-ID: <348202.rc2507986836@nixpkgs.nixlore.dev>
In-Reply-To: <348202.patch.6e786e0df365@nixpkgs.nixlore.dev>
References: <348202@nixpkgs.nixlore.dev> <348202.patch.6e786e0df365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348202#discussion_r2507986836
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/az/azure-sdk-for-cpp/package.nix b/pkgs/by-name/az/azure-sdk-for-cpp/package.nix
> @@ -0,0 +1,96 @@
> [...]
> +  curl,
> +  apple-sdk,
> +  openssl,
> +}:
> +stdenvNoCC.mkDerivation (finalAttrs: {
> +  name = "azure-sdk-for-cpp";
> +
> +  propagatedBuildInputs = [

With `propagated*Inputs`, all these dependencies gets injected into the build environment or every direct/indirect dependent packages. This feels unclean and partially defeats the purpose of Nix's dependency isolation.

Do you have strong arguments to propagate all these packages? E.g., is there evidence of build tools like `cmake` or `pkg-config` expecting one of these indirect dependencies in the build environment?
