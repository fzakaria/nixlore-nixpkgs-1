From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anki-bin: clear plugin path environment variable
Date: Mon, 25 Mar 2024 20:02:16 +0000
Message-ID: <298981.rc1538166198@nixpkgs.nixlore.dev>
In-Reply-To: <298981.patch.23251e3e0c2c@nixpkgs.nixlore.dev>
References: <298981@nixpkgs.nixlore.dev> <298981.patch.23251e3e0c2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298981#discussion_r1538166198
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/anki/bin.nix b/pkgs/games/anki/bin.nix
> @@ -54,6 +54,10 @@ let
>      inherit pname version;
>      name = null; # Appimage sets it to "appimage-env"
>  
> +    profile = ''
> +      unset QT_PLUGIN_PATH

```suggestion
      # anki vendors QT and mixing QT versions usually causes crashes
      unset QT_PLUGIN_PATH
```
