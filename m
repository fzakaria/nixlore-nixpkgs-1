From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] olympus{,-unwrapped}: init at 25.04.20.01
Date: Thu, 01 May 2025 20:03:48 +0000
Message-ID: <309327.rc2070735055@nixpkgs.nixlore.dev>
In-Reply-To: <309327.patch.3be662c31b6c@nixpkgs.nixlore.dev>
References: <309327@nixpkgs.nixlore.dev> <309327.patch.3be662c31b6c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309327#discussion_r2070735055
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ol/olympus/package.nix b/pkgs/by-name/ol/olympus/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +      (wrapper-to-env miniinstallerWrapper);
> +
> +in
> +symlinkJoin {
> +
> +  inherit (olympus-unwrapped) src meta;
> +  pname = pname;
> +  version = version;

```suggestion
  inherit (olympus-unwrapped) version meta;
  pname = "olympus";
```
`symlinkJoin` doesn't need a `src`.
