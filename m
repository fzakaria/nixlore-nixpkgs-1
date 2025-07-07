From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] signal-desktop: fix cross compilation
Date: Mon, 07 Jul 2025 14:57:56 +0000
Message-ID: <423089.rc2190340189@nixpkgs.nixlore.dev>
In-Reply-To: <423089.patch.c514f72fb972@nixpkgs.nixlore.dev>
References: <423089@nixpkgs.nixlore.dev> <423089.patch.c514f72fb972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423089#discussion_r2190340189
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/signal-desktop/webrtc.nix b/pkgs/by-name/si/signal-desktop/webrtc.nix
> @@ -54,27 +73,45 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -    "treat_warnings_as_errors=false"
> +  gnFlags =
> +    [
> +      # webrtc uses chromium's `src/build/BUILDCONFIG.gn`. many of these flags
> +      # are copied from pkgs/applications/networking/browsers/chromium/common.nix.
> +      ''target_os="linux"''
> +      ''target_cpu="${chromiumRosettaStone.cpu stdenv.hostPlatform}"''
> +      ''pkg_config="${pkgsBuildHost.pkg-config}/bin/${stdenv.cc.targetPrefix}pkg-config"''

Haven't tested this but I think it should get picked up from the PATH since it's in `nativeBuildInputs`.
```suggestion
      ''pkg_config="${stdenv.cc.targetPrefix}pkg-config"''
```
