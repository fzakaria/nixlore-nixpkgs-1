From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fluffychat: 1.26.1 -> 1.27.0
Date: Sat, 14 Jun 2025 13:31:39 +0000
Message-ID: <416687.rc2146944734@nixpkgs.nixlore.dev>
In-Reply-To: <416687.patch.8307d607b4d4@nixpkgs.nixlore.dev>
References: <416687@nixpkgs.nixlore.dev> <416687.patch.8307d607b4d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416687#discussion_r2146944734
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/fluffychat/package.nix b/pkgs/by-name/fl/fluffychat/package.nix
> @@ -20,33 +20,44 @@ let
> [...]
> +      hash = "sha256-kt4VpegxcZ+d0NIKan2A0AUqFLdYNcU9HY/4zyd2eSU=";
>      };
>  
> +    # lib/widgets/mxc_image.dart:119:16: Error: The getter '_' isn't defined for the class '_MxcImageState'.
> +    #  - '_MxcImageState' is from 'package:fluffychat/widgets/mxc_image.dart' ('lib/widgets/mxc_image.dart').
> +    # Try correcting the name to the name of an existing getter, or defining a getter or field named '_'.
> +    #       _tryLoad(_);
> +    #                ^

@mkg20001 if you have some understanding of flutter, could you investigate why this wasn't a problem for upstream CI?
The code is in https://github.com/krille-chan/fluffychat/blob/v1.27.0/lib/widgets/mxc_image.dart
