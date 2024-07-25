From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xcodeenv: accept version & perform runtime checks
Date: Thu, 25 Jul 2024 16:30:50 +0000
Message-ID: <324248.rc1691779981@nixpkgs.nixlore.dev>
In-Reply-To: <324248.patch.15d5ce368772@nixpkgs.nixlore.dev>
References: <324248@nixpkgs.nixlore.dev> <324248.patch.15d5ce368772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324248#discussion_r1691779981
X-GitHub-Login: toonn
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

Since we don't have a version to include how about exchanging "plus" for "impure?"
