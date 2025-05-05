From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] olympus{,-unwrapped}: init at 25.04.20.01
Date: Mon, 05 May 2025 03:37:23 +0000
Message-ID: <309327.rc2072811349@nixpkgs.nixlore.dev>
In-Reply-To: <309327.patch.3be662c31b6c@nixpkgs.nixlore.dev>
References: <309327@nixpkgs.nixlore.dev> <309327.patch.3be662c31b6c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309327#discussion_r2072811349
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ol/olympus-unwrapped/package.nix b/pkgs/by-name/ol/olympus-unwrapped/package.nix
> @@ -0,0 +1,104 @@
> [...]
> +  # The script find-love is hacked to use love from nixpkgs.
> +  # It is used to launch Loenn from Olympus.
> +  # I assume --fused is so saves are properly made (https://love2d.org/wiki/love.filesystem).
> +  preInstall = ''
> +    mkdir -p ${phome}
> +    makeWrapper ${lib.getExe love} ${phome}/find-love \
> +      --add-flags "--fused"
> +

```suggestion
    install -Dm755 suppress-output.sh ${phome}/suppress-output

```
