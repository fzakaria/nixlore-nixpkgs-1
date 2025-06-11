From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pulsemeeter: init at 1.2.14
Date: Wed, 11 Jun 2025 03:08:31 +0000
Message-ID: <415035.rc2139108492@nixpkgs.nixlore.dev>
In-Reply-To: <415035.patch.9b1400ac9990@nixpkgs.nixlore.dev>
References: <415035@nixpkgs.nixlore.dev> <415035.patch.9b1400ac9990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415035#discussion_r2139108492
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pu/pulsemeeter/package.nix b/pkgs/by-name/pu/pulsemeeter/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +  nativeBuildInputs = [
> +    wrapGAppsHook3
> +    gobject-introspection
> +  ];
> +
> +  buildInputs = [
> +    libappindicator
> +    libpulseaudio

```suggestion
    libpulseaudio
    bash
```

There's a `#!/usr/bin/env bash` shebang in `$out/bin/pmctl`. Add this to replace it.

You may need `patchShebangs $out/bin/pmctl` in `postInstall`. Not sure.
