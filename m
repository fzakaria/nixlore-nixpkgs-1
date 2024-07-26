From: "siddarthkay" <siddarthkay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xcodeenv: accept version & perform runtime checks
Date: Fri, 26 Jul 2024 05:50:28 +0000
Message-ID: <324248.rc1692544015@nixpkgs.nixlore.dev>
In-Reply-To: <324248.rc1691780806@nixpkgs.nixlore.dev>
References: <324248@nixpkgs.nixlore.dev> <324248.rc1691780806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324248#discussion_r1692544015
X-GitHub-Login: siddarthkay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/mobile/xcodeenv/compose-xcodewrapper.nix b/pkgs/development/mobile/xcodeenv/compose-xcodewrapper.nix
> @@ -1,19 +1,43 @@
> [...]
> +    done
> +
> +    echo "The installed Xcode version ($currentVer) does not match any of the allowed versions: ${lib.concatStringsSep ", " versions}"
> +    echo "Please update your local Xcode installation to match one of the allowed versions"
> +    exit 1
> +  ''
> +  else
> +    writeShellScriptBin "xcodebuild" ''

Could you expand a bit on what you mean here?
