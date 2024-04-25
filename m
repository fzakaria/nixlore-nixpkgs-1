From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] soundconverter: 4.0.3 -> 4.0.5
Date: Thu, 25 Apr 2024 17:58:14 +0000
Message-ID: <306447.rc1579904139@nixpkgs.nixlore.dev>
In-Reply-To: <306447.patch.5e94864f85ac@nixpkgs.nixlore.dev>
References: <306447@nixpkgs.nixlore.dev> <306447.patch.5e94864f85ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306447#discussion_r1579904139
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

```suggestion
      substituteInPlace tests/testcases/gui_integration.py --replace-fail \
        "for encoder in ['fdkaacenc', 'faac', 'avenc_aac']:" \
        "for encoder in ['fdkaacenc', 'avenc_aac']:"
```
