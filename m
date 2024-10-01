From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] marble-shell-theme: init at 46.2.3
Date: Tue, 01 Oct 2024 20:17:52 +0000
Message-ID: <345689.rc1783481987@nixpkgs.nixlore.dev>
In-Reply-To: <345689.patch.edab40d27f5a@nixpkgs.nixlore.dev>
References: <345689@nixpkgs.nixlore.dev> <345689.patch.edab40d27f5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345689#discussion_r1783481987
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/marble-shell-theme/package.nix b/pkgs/by-name/ma/marble-shell-theme/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "Shell theme for GNOME DE";
> +    license = lib.licenses.gpl3;
> +    platforms = lib.platforms.linux;
> +    homepage = "https://github.com/imarkoff/Marble-shell-theme";

Maybe wrap the derivation with `mkDerivation (finalAttrs: { ... })`.

```suggestion
    homepage = "https://github.com/imarkoff/Marble-shell-theme";
    changelog = "https://github.com/imarkoff/Marble-shell-theme/releases/tag/${finalAttrs.version}";
```
