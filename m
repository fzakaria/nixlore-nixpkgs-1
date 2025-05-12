From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eloquent: init at 1.2
Date: Mon, 12 May 2025 08:40:42 +0000
Message-ID: <406301.rc2084147710@nixpkgs.nixlore.dev>
In-Reply-To: <406301.patch.acc13227f63a@nixpkgs.nixlore.dev>
References: <406301@nixpkgs.nixlore.dev> <406301.patch.acc13227f63a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406301#discussion_r2084147710
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/el/eloquent/package.nix b/pkgs/by-name/el/eloquent/package.nix
> @@ -0,0 +1,87 @@
> [...]
> +
> +  postPatch = ''
> +    substituteInPlace troll/gjspack/bin/gjspack --replace "/usr/bin/env -S gjs" "${gjs}/bin/gjs"
> +
> +    substituteInPlace src/languagetool.js --replace "/app/LanguageTool/languagetool-server.jar" "${languagetool}/share/languagetool-server.jar"
> +
> +    substituteInPlace src/languagetool.js --replace "--config" ""
> +    substituteInPlace src/languagetool.js --replace "/app/share/server.properties" ""

```suggestion
    substituteInPlace src/languagetool.js --replace-fail "--config" ""
    substituteInPlace src/languagetool.js --replace-fail "/app/share/server.properties" ""
```
