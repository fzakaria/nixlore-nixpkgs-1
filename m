From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] framework-plymouth: init at 0-unstable-2021-12-20
Date: Sun, 06 Apr 2025 05:21:41 +0000
Message-ID: <396483.rc2030041498@nixpkgs.nixlore.dev>
In-Reply-To: <396483.patch.7ab29bab9528@nixpkgs.nixlore.dev>
References: <396483@nixpkgs.nixlore.dev> <396483.patch.7ab29bab9528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396483#discussion_r2030041498
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/framework-plymouth/package.nix b/pkgs/by-name/fr/framework-plymouth/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +      34s/^/UseFirmwareBackground=true\n/  # display uefi logo @ reboot
> +    }' "$out"/share/plymouth/themes/framework/framework.plymouth
> +    sed -i "s@/usr/@$out/@" "$out"/share/plymouth/themes/framework/framework.plymouth
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {

```suggestion
  meta = {
```
