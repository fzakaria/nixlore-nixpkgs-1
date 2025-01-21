From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] localsend: fix autostart and refactor
Date: Tue, 21 Jan 2025 12:37:54 +0000
Message-ID: <375505.rc1923655082@nixpkgs.nixlore.dev>
In-Reply-To: <375505.rc1923607818@nixpkgs.nixlore.dev>
References: <375505@nixpkgs.nixlore.dev> <375505.rc1923607818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375505#discussion_r1923655082
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/localsend/package.nix b/pkgs/by-name/lo/localsend/package.nix
> @@ -36,8 +35,11 @@ let
>        pasteboard = "sha256-lJA5OWoAHfxORqWMglKzhsL1IFr9YcdAQP/NVOLYB4o=";
>      };
>  
> +    postPatch = ''
> +      sed -i 's|Exec=''${Platform.resolvedExecutable}|Exec=localsend_app|g' lib/util/native/autostart_helper.dart

```nix
    postPatch = ''
      substituteInPlace lib/util/native/autostart_helper.dart \
        --replace-fail 'Exec=''${Platform.resolvedExecutable}' "Exec=localsend_app"
    '';
```

This works for me.
