From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plymouth-matrix-theme: init at 0.1.0-unstable-19-02-2017
Date: Fri, 17 May 2024 17:26:02 +0000
Message-ID: <312459.rc1605349346@nixpkgs.nixlore.dev>
In-Reply-To: <312459.patch.faf799b9d200@nixpkgs.nixlore.dev>
References: <312459@nixpkgs.nixlore.dev> <312459.patch.faf799b9d200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312459#discussion_r1605349346
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/plymouth-matrix-theme/package.nix b/pkgs/by-name/pl/plymouth-matrix-theme/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +  fetchFromGitHub,
> +  lib,
> +  unstableGitUpdater,
> +}:
> +
> +stdenvNoCC.mkDerivation {
> +  pname = "plymouth-matrix-theme";
> +  version = "0.1.0-unstable-19-02-2017";

Should be `YYYY-MM-DD`, not `DD-MM-YYYY`. Running the updateScript will fail because it thinks the version is different.

```
+ update-source-version plymouth-matrix-theme 0.1.0-unstable-2017-02-19 --rev=b2268f25dea7537ed5709b00d5a83b3600265c54
update-source-version: error: Failed to replace source revision 'b2268f25dea7537ed5709b00d5a83b3600265c54' to 'b2268f25dea7537ed5709b00d5a83b3600265c54' in 'plymouth-matrix-theme'!
```
