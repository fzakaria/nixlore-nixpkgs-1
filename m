From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xcodeenv: accept version & perform runtime checks
Date: Fri, 06 Sep 2024 11:26:14 +0000
Message-ID: <324248.rc1746962080@nixpkgs.nixlore.dev>
In-Reply-To: <324248.patch.15d5ce368772@nixpkgs.nixlore.dev>
References: <324248@nixpkgs.nixlore.dev> <324248.patch.15d5ce368772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324248#discussion_r1746962080
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/mobile/xcodeenv/compose-xcodewrapper.nix b/pkgs/development/mobile/xcodeenv/compose-xcodewrapper.nix
> @@ -1,18 +1,42 @@
> [...]
> +    exit 1
> +  '';
> +in
>  stdenv.mkDerivation {
> -  pname = "xcode-wrapper${lib.optionalString allowHigher "-plus"}";
> -  inherit version;
> +  pname = "xcode-wrapper-impure";
> +  version = if versions != [ ] then lib.concatStringsSep "," versions else "";

No need to guard this, the result for an empty list is `""`.
