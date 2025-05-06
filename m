From: "redyf" <redyf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] scalar: init at 0.1.188
Date: Tue, 06 May 2025 00:05:30 +0000
Message-ID: <404242.rc2074452320@nixpkgs.nixlore.dev>
In-Reply-To: <404242.rc2072770651@nixpkgs.nixlore.dev>
References: <404242@nixpkgs.nixlore.dev> <404242.rc2072770651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404242#discussion_r2074452320
X-GitHub-Login: redyf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/scalar/package.nix b/pkgs/by-name/sc/scalar/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +    cp -r usr/share/icons/hicolor/* $out/share/icons/hicolor/
> +  '';
> +
> +  desktopItems = [
> +    (makeDesktopItem {
> +      name = pname;
> +      exec = pname;
> +      icon = pname;

Good point, maybe we can do something like:

```diff
- name = pname;
- exec = pname;
- icon = pname;
+ name = "scalar"; # This will generate scalar.desktop
+ exec = "${pname}"; # Use the binary name for execution
+ icon = "scalar"; # Use the actual icon name
```
I believe it would make the package more robust against name changes this way. exec would always point to the actual executable that gets installed.
