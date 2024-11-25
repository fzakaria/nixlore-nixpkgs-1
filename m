From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] olympus{,-unwrapped}: init at 25.04.20.01
Date: Mon, 25 Nov 2024 17:13:06 +0000
Message-ID: <309327.rc1856981233@nixpkgs.nixlore.dev>
In-Reply-To: <309327.patch.3be662c31b6c@nixpkgs.nixlore.dev>
References: <309327@nixpkgs.nixlore.dev> <309327.patch.3be662c31b6c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309327#discussion_r1856981233
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ol/olympus/package.nix b/pkgs/by-name/ol/olympus/package.nix
> @@ -0,0 +1,169 @@
> [...]
> +  # This is needed to override if launching from olympus
> +  # Some examples for celesteWrapper:
> +  # - null or "": Do not use wrapper.
> +  # - steam-run: Use steam-run.
> +  # - "steam-run": Use steam-run command available from PATH.
> +  # - writeShellScriptBin { ... }: Use a custom script.
> +  # - ./my-wrapper.sh: Use a custom script.
> +  # In any case, it can be overridden at runtime by OLYMPUS_CELESTE_WRAPPER.

```suggestion
  # These need overriding if you launch Celeste/Loenn/MiniInstaller from Olympus.
  # Some examples:
  # - null: Use default wrapper.
  # - "": Do not use wrapper.
  # - steam-run: Use steam-run.
  # - "steam-run": Use steam-run command available from PATH.
  # - writeShellScriptBin { ... }: Use a custom script.
  # - ./my-wrapper.sh: Use a custom script.
  # In any case, it can be overridden at runtime by OLYMPUS_{CELESTE,LOENN,MINIINSTALLER}_WRAPPER.
```
