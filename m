From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] keyviz: init at 2.0.0a2
Date: Wed, 28 Aug 2024 16:07:18 +0000
Message-ID: <331290.rc1734954096@nixpkgs.nixlore.dev>
In-Reply-To: <331290.patch.3a3b1749022f@nixpkgs.nixlore.dev>
References: <331290@nixpkgs.nixlore.dev> <331290.patch.3a3b1749022f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331290#discussion_r1734954096
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ke/keyviz/package.nix b/pkgs/by-name/ke/keyviz/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +
> +  desktopItems = [
> +    (makeDesktopItem {
> +      name = "keyviz";
> +      exec = pname;
> +      icon = pname;
> +      desktopName = pname;
> +      genericName = pname;

```suggestion
      exec = "keyviz";
      icon = "keyviz";
      desktopName = "keyviz";
      genericName = "keyviz";
```
those values depend on the binary name, icon file name, desktop file name and value inside the binary. They are only by coincidence matching with pname we try to avoid using pname where it is logically not correct.
