From: "baalajimaestro" <baalajimaestro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] standardnotes: 3.181.23 -> 3.191.4
Date: Fri, 14 Jun 2024 11:45:53 +0000
Message-ID: <296421.c2167849883@nixpkgs.nixlore.dev>
In-Reply-To: <296421@nixpkgs.nixlore.dev>
References: <296421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296421#issuecomment-2167849883
X-GitHub-Login: baalajimaestro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
  standardnotes_overlay = self: super: {
    standardnotes = super.standardnotes.overrideAttrs (oldAttrs: rec {
      version = "3.194.0";
      src = super.fetchurl {
        url = "https://github.com/standardnotes/app/releases/download/%40standardnotes%2Fdesktop%403.194.0/standard-notes-3.194.0-linux-amd64.deb";
        sha512 = "sha512-RLeDqkeHtSW6Tk9P8qZvXtB92joxo6caOUVx1bPjKn+b8Wvnfs4lE0jjldQlOaHXVs20luI+dMu1xRyQCZU6gA==";
      };
      updateAutotoolsGnuConfigScriptsPhase = ":";
      installPhase = ''
        runHook preInstall

        mkdir -p $out/bin $out/share/standardnotes
        cp -R usr/share/{applications,icons} $out/share
        cp -R opt/Standard\ Notes/resources/app.asar $out/share/standardnotes/

        makeWrapper ${pkgs.electron_27}/bin/electron $out/bin/standardnotes \
          --add-flags $out/share/standardnotes/app.asar \
          --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ pkgs.libsecret pkgs.stdenv.cc.cc.lib ]}

        ${pkgs.desktop-file-utils}/bin/desktop-file-install --dir $out/share/applications \
          --set-key Exec --set-value standardnotes usr/share/applications/standard-notes.desktop

        runHook postInstall
      '';

    });
  };
  ```
  Overlay for anyone who wishes to update theirs, until this is sorted out properly
