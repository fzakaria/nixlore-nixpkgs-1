From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] globalprotect-openconnect_2: init at 2.3.9
Date: Wed, 13 Nov 2024 15:16:42 +0000
Message-ID: <350777.rc1840558381@nixpkgs.nixlore.dev>
In-Reply-To: <350777.patch.cf460b6c4e9f@nixpkgs.nixlore.dev>
References: <350777@nixpkgs.nixlore.dev> <350777.patch.cf460b6c4e9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350777#discussion_r1840558381
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gl/globalprotect-openconnect_2/package.nix b/pkgs/by-name/gl/globalprotect-openconnect_2/package.nix
> @@ -0,0 +1,138 @@
> [...]
> +      replacements = builtins.filter (v: v != null) [
> +        "/usr/bin/gpclient $out/bin/gpclient"
> +        "/usr/bin/gpservice $out/bin/gpservice"
> +        "/usr/bin/gpgui-helper $out/bin/gpgui-helper"
> +        "/usr/bin/gpauth $out/bin/gpauth"
> +        (if includeUnfreeGui then "/usr/bin/gpgui ${gpgui}/bin/gpgui" else null)
> +      ];
> +      replacements-string = lib.strings.concatMapStringsSep " " (l: "--replace-fail ${l}") replacements;

IMO we can just write this out, it is not that much code but way less complex
