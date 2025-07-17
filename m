From: "priegger" <priegger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] resumed: update to 6.0.0, add update script, fix "---version" and add version test, use finalAttrs
Date: Thu, 17 Jul 2025 08:38:43 +0000
Message-ID: <425386.rc2212699170@nixpkgs.nixlore.dev>
In-Reply-To: <425386.patch.c10240429b3a@nixpkgs.nixlore.dev>
References: <425386@nixpkgs.nixlore.dev> <425386.patch.c10240429b3a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425386#discussion_r2212699170
X-GitHub-Login: priegger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/resumed/package.nix b/pkgs/by-name/re/resumed/package.nix
> @@ -2,20 +2,46 @@
> [...]
> +    sed -i 's/"version": ".*"/"version": "${finalAttrs.version}"/' package.json
> +  '';
> +
> +  dontNpmPrune = true;
> +
> +  postInstall = ''
> +    wrapProgram $out/bin/resumed \
> +      --set PUPPETEER_EXECUTABLE_PATH ${lib.getExe chromium}/bin/chromium

```suggestion
      --set PUPPETEER_EXECUTABLE_PATH ${lib.getExe chromium}
```
