From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] speedify: init at 15.6.4-12495
Date: Mon, 16 Jun 2025 13:28:15 +0000
Message-ID: <415937.rc2150013205@nixpkgs.nixlore.dev>
In-Reply-To: <415937.patch.1c26e0e7a9b5@nixpkgs.nixlore.dev>
References: <415937@nixpkgs.nixlore.dev> <415937.patch.1c26e0e7a9b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415937#discussion_r2150013205
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/speedify/package.nix b/pkgs/by-name/sp/speedify/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +    runHook preInstall
> +
> +    substituteInPlace "usr/share/speedify/SpeedifyStartup.sh" \
> +      --replace-fail '/usr/share/' "$out/share/"
> +    substituteInPlace "usr/share/speedify/SpeedifyShutdown.sh" \
> +      --replace-fail '/usr/share/' "$out/share/"
> +    substituteInPlace "usr/share/speedify/GenerateLogs.sh" \
> +      --replace-fail '/usr/share/' "$out/share/"

```suggestion
    substituteInPlace "usr/share/speedify/SpeedifyStartup.sh" "usr/share/speedify/SpeedifyShutdown.sh" "usr/share/speedify/GenerateLogs.sh" \
      --replace-fail '/usr/share/' "$out/share/"
```
we can combine those
