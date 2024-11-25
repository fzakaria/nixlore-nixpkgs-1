From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: wmstickynotes
Date: Mon, 25 Nov 2024 21:29:41 +0000
Message-ID: <357217.c2499075132@nixpkgs.nixlore.dev>
In-Reply-To: <357217@nixpkgs.nixlore.dev>
References: <357217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/357217#issuecomment-2499075132
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since I'm not exactly sure of the utility of this beyond a select few — seriously there are so many modern alternatives — I'm not making a PR for this but you can take the derivation if you need to (perfectly PR-ready if you decide to PR it yourself)

```nix
{
  lib,
  stdenv,
  fetchzip,
  pkg-config,
  gtk2,
  versionCheckHook,
}:
stdenv.mkDerivation (finalAttrs: {
  pname = "wmstickynotes";
  version = "0.7";

  src = fetchzip {
    url = "mirror://sourceforge/wmstickynotes/wmstickynotes-${finalAttrs.version}.tar.gz";
    hash = "sha256-F/eukXXOCBP4zzoIJxmK1ufWunxgPeep7lsWmT055PI=";
  };

  nativeBuildInputs = [ pkg-config ];

  buildInputs = [ gtk2 ];

  doInstallCheck = true;
  nativeInstallCheckInputs = [ versionCheckHook ];

  meta = {
    description = "Dockapp for keeping small notes around on the desktop";
    homepage = "https://sourceforge.net/projects/wmstickynotes/";
    license = with lib.licenses; [ gpl3Only ];
    maintainers = with lib.maintainers; [ pluiedev ];
    platforms = lib.platforms.linux;
    mainProgram = "wmstickynotes";
  };
})
```
