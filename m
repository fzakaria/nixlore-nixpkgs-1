From: "alapshin" <alapshin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/linkwarden: init module, linkwarden: init at 2.13.0
Date: Thu, 17 Jul 2025 18:38:55 +0000
Message-ID: <347353.rc2214035244@nixpkgs.nixlore.dev>
In-Reply-To: <347353.rc2213689968@nixpkgs.nixlore.dev>
References: <347353@nixpkgs.nixlore.dev> <347353.rc2213689968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347353#discussion_r2214035244
X-GitHub-Login: alapshin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/linkwarden.nix b/nixos/modules/services/web-apps/linkwarden.nix
> @@ -0,0 +1,291 @@
> [...]
> +      # it should look like a path.
> +      check = it: lib.isString it && lib.types.path.check it;
> +    }
> +  );
> +
> +  startupScript =
> +    arg:
> +    if cfg.secretFiles == { } then

It turns out the problem is not space but usage of `++` operator at this part
```
"${lib.getExe cfg.package}" ++ arg
```
This operator expects lists but both arguments are strings.
Unless I miss something and there is a case where `arg` could be a list the correct fix is to replace this line with
```
"${lib.getExe cfg.package} " + arg
```
(note that trailing space is needed in this case).
