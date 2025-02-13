From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] frr: add optional grpc support via grpcSupport parameter
Date: Thu, 13 Feb 2025 08:41:53 +0000
Message-ID: <373865.rc1954059540@nixpkgs.nixlore.dev>
In-Reply-To: <373865.patch.fb5b018fb436@nixpkgs.nixlore.dev>
References: <373865@nixpkgs.nixlore.dev> <373865.patch.fb5b018fb436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373865#discussion_r1954059540
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/frr/package.nix b/pkgs/by-name/fr/frr/package.nix
> @@ -124,6 +133,10 @@ stdenv.mkDerivation (finalAttrs: {
>      net-snmp
>    ] ++ lib.optionals (lib.meta.availableOn stdenv.hostPlatform elfutils) [
>      elfutils
> +  ] ++ lib.optionals grpcSupport [
> +    grpc
> +    protobuf
> +    which

Is `which` really a runtime dependency? If it's only used at buildtime, this should go into `nativeBuildInputs`.
