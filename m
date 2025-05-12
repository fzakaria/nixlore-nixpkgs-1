From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vcpkg: 2025.02.14 -> 2025.04.09
Date: Mon, 12 May 2025 15:45:36 +0000
Message-ID: <393542.rc2084976336@nixpkgs.nixlore.dev>
In-Reply-To: <393542@nixpkgs.nixlore.dev>
References: <393542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393542#discussion_r2084976336
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/imgui/default.nix b/pkgs/development/libraries/imgui/default.nix
> @@ -32,26 +34,36 @@
> [...]
> -    patches = [
> -      # Install imgui into split outputs:
> -      (fetchpatch {
> +    patches = lib.optionals vcpkgRevs.postSdl3 [
> +      # This patch was not accepted mainstream, as out-of-scope
> +      # and also to not encourage dependencies between Nixpkgs and Vcpkg.
> +      # Currently @SomeoneSerge is responsible for rebasing it when necessary.
> +      # Consider vendoring instead?

So far this isn't going too great, it's not good to block updates like this...
