From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] azure-sdk-for-cpp: init at various versions
Date: Sun, 09 Nov 2025 19:03:42 +0000
Message-ID: <348202.rc2508262891@nixpkgs.nixlore.dev>
In-Reply-To: <348202.rc2507986836@nixpkgs.nixlore.dev>
References: <348202@nixpkgs.nixlore.dev> <348202.rc2507986836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348202#discussion_r2508262891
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

How about we make `azure-sdk-for-cpp` the scope, and exposes a set `azure-sdk-for-cpp.sdkPackages` for people to append to their package's `buildInputs`?
