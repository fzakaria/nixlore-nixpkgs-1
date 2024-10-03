From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] darwin: change the SDK pattern, update the SDKs, and update source releases
Date: Thu, 03 Oct 2024 21:57:15 +0000
Message-ID: <346043.rc1786885996@nixpkgs.nixlore.dev>
In-Reply-To: <346043.rc1786178219@nixpkgs.nixlore.dev>
References: <346043@nixpkgs.nixlore.dev> <346043.rc1786178219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346043#discussion_r1786885996
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/apple-sdk/common/rewrite-sdk-paths.nix b/pkgs/by-name/ap/apple-sdk/common/rewrite-sdk-paths.nix
> @@ -0,0 +1,18 @@
> +{ lib, sdkVersion }:
> +
> +let
> +  name = "MacOSX${lib.versions.majorMinor sdkVersion}.sdk";
> +in
> +self: super: {
> +  # Rewrite the stubs to point to dylibs in the SDK instead of at system locations. This is needed for umberalla
> +  # frameworks in older SDKs, which don’t also embed their stubs.

Maybe, but I haven’t checked whether there are frameworks other than libSystem that only include references to sub-frameworks instead of embedding their stubs in the umbrella definition.
