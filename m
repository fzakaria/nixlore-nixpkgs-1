From: "siddarthkay" <siddarthkay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xcodeenv: accept version & perform runtime checks
Date: Fri, 26 Jul 2024 05:49:58 +0000
Message-ID: <324248.rc1692543679@nixpkgs.nixlore.dev>
In-Reply-To: <324248.rc1691779981@nixpkgs.nixlore.dev>
References: <324248@nixpkgs.nixlore.dev> <324248.rc1691779981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324248#discussion_r1692543679
X-GitHub-Login: siddarthkay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/mobile/xcodeenv/compose-xcodewrapper.nix b/pkgs/development/mobile/xcodeenv/compose-xcodewrapper.nix
> @@ -1,19 +1,43 @@
> [...]
> +    writeShellScriptBin "xcodebuild" ''
> +      exec "${xcodebuildPath}" "$@"
> +  '';
> +in
>  stdenv.mkDerivation {
> -  pname = "xcode-wrapper${lib.optionalString allowHigher "-plus"}";
> -  inherit version;
> +  pname = "xcode-wrapper-plus";

yeah sure I think impure also sounds good
