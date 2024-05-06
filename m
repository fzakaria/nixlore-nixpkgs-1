From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] soundconverter: 4.0.3 -> 4.0.5
Date: Mon, 06 May 2024 14:51:08 +0000
Message-ID: <306447.rc1591130272@nixpkgs.nixlore.dev>
In-Reply-To: <306447.rc1579904139@nixpkgs.nixlore.dev>
References: <306447@nixpkgs.nixlore.dev> <306447.rc1579904139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306447#discussion_r1591130272
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/soundconverter/package.nix b/pkgs/by-name/so/soundconverter/package.nix
> @@ -0,0 +1,116 @@
> [...]
> +      }
> +      # FIXME: Fails due to weird Gio.file_parse_name() behavior.
> +      sed -i '49 a\    @unittest.skip("Gio.file_parse_name issues")' tests/testcases/names.py
> +    ''
> +    + lib.optionalString (!faacSupport) ''
> +      substituteInPlace tests/testcases/gui_integration.py --replace-warn \
> +        "for encoder in ['fdkaacenc', 'faac', 'avenc_aac']:" \
> +        "for encoder in ['fdkaacenc', 'avenc_aac']:"

I think you missed this by accident
