From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] olympus{,-unwrapped}: init at 25.04.20.01
Date: Sun, 15 Dec 2024 16:59:32 +0000
Message-ID: <309327.rc1885767477@nixpkgs.nixlore.dev>
In-Reply-To: <309327.rc1882986362@nixpkgs.nixlore.dev>
References: <309327@nixpkgs.nixlore.dev> <309327.rc1882986362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309327#discussion_r1885767477
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ol/olympus/package.nix b/pkgs/by-name/ol/olympus/package.nix
> @@ -0,0 +1,170 @@
> [...]
> +    else if wrapper != null then
> +      wrapper
> +    else
> +      "";
> +
> +  miniinstaller-wrapper =
> +    if miniinstallerWrapper == null then
> +      (writeShellScript "miniinstaller-wrapper" "${miniinstaller-fhs}/bin/${miniinstaller-fhs.name} -c \"$@\"")

```nix
writeShellScript "miniinstaller-wrapper" "exec ${lib.getExe miniinstaller-fhs} -c \"$@\""
```

[Why use `exec`.](https://unix.stackexchange.com/q/279024/529321)
