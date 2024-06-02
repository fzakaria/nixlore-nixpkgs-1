From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbgate: init at 5.2.8
Date: Sun, 02 Jun 2024 14:46:30 +0000
Message-ID: <311405.rc1623464680@nixpkgs.nixlore.dev>
In-Reply-To: <311405.patch.481f0b1409e5@nixpkgs.nixlore.dev>
References: <311405@nixpkgs.nixlore.dev> <311405.patch.481f0b1409e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311405#discussion_r1623464680
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/db/dbgate/package.nix b/pkgs/by-name/db/dbgate/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +          hash = "sha256-gxojSSk7prhnd9fy56B9H+Cj6COBLc7xPfV8dTvSO0c=";
> +        };
> +        x86_64-linux = {
> +          url = "https://github.com/${pname}/${pname}/releases/download/v${version}/${pname}-${version}-linux_x86_64.AppImage";
> +          hash = "sha256-/Vfd0R+Mzx1CJKkC7dj99pbuuyh8PJtbYlH3wtwVxSM=";
> +        };
> +        x86_64-darwin = {
> +          url = "https://github.com/${pname}/${pname}/releases/download/v${version}/${pname}-${version}-mac_x64.dmg";

```suggestion
        aarch64-linux = {
          url = "https://github.com/dbgate/dbgate/releases/download/v${version}/dbgate-${version}-linux_arm64.AppImage";
          hash = "sha256-gxojSSk7prhnd9fy56B9H+Cj6COBLc7xPfV8dTvSO0c=";
        };
        x86_64-linux = {
          url = "https://github.com/dbgate/dbgate/releases/download/v${version}/dbgate-${version}-linux_x86_64.AppImage";
          hash = "sha256-/Vfd0R+Mzx1CJKkC7dj99pbuuyh8PJtbYlH3wtwVxSM=";
        };
        x86_64-darwin = {
          url = "https://github.com/dbgate/dbgate/releases/download/v${version}/dbgate-${version}-mac_x64.dmg";
```
substituting pname is an anti pattern
