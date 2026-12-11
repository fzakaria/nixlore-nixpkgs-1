From: "pgattic" <pgattic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] horizon: init at 0.2.87 & 2026-12-07
Date: Fri, 11 Dec 2026 23:19:36 +0000
Message-ID: <580999.rc4895184936@nixpkgs.nixlore.dev>
In-Reply-To: <580999@nixpkgs.nixlore.dev>
References: <580999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580999#discussion_r4895184936
X-GitHub-Login: pgattic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ho/horizon-launcher/package.nix b/pkgs/by-name/ho/horizon-launcher/package.nix
> @@ -0,0 +1,177 @@
> [...]
> +      hash = "sha256-vOUyT+ujaEpHPUK7t8xICuXsIEoQv3ENxIp14m1tmaw=";
> +    };
> +
> +    cargoRoot = "launcher";
> +    buildAndTestSubdir = "launcher";
> +
> +    cargoHash = "sha256-/G8XR0GHfeIeD0liU6XqfmimWF9gwJG6ftliyVu+6sY=";
> +

I know the relevant logic was moved to a different file since the last time I suggested this, so I understand if you don't want to maintain the patch anymore, but this is how we would prevent it from creating desktop entries in the user's home directory as of the latest updates. Up to you if we do it still or not.

```suggestion

    # Nix installs the desktop entries and icons. Do not create per-user copies
    # at startup; keep explicit desktop-entry commands available.
    postPatch = ''
      substituteInPlace launcher/src/launcher_setup.rs \
        --replace-fail 'let _ = horizon_launcher::desktop::repair(backend::exe_path());' \
          '// Desktop integration is provided by the Nix package.'
    '';
```
