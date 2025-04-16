From: "Xdavius" <Xdavius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [BUG] Lutris : missing gettext and build Po files for traductions
Date: Wed, 16 Apr 2025 03:19:45 +0000
Message-ID: <399050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/399050
X-GitHub-Login: Xdavius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi maintainers,

As a french user, I normally use Lutris in French. But I encountered that my Lutris was still in English after lots of tests.

After watching the code, I haven't see gettext in depends or makedepends.

I have sent the code to IA because I'm not good in nix system and it send me this code to be added 

```lutris-unwrapped.overrideAttrs (old: {
  nativeBuildInputs = old.nativeBuildInputs ++ [ pkgs.gettext ];
  postInstall = (old.postInstall or "") + ''
    make -C po install DESTDIR=$out
  '';
})```

On Archlinux, all the Lutris package is build and installed with meson so I don't know if the provided code above is good.

Maybe someone can create a PR to fix the package to have traductions working ?

Best regards

---
GitHub: https://github.com/NixOS/nixpkgs/issues/399050
