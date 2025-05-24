From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] parabolic: patch executable paths
Date: Sat, 24 May 2025 02:33:37 +0000
Message-ID: <407695.c2906317035@nixpkgs.nixlore.dev>
In-Reply-To: <407695@nixpkgs.nixlore.dev>
References: <407695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407695#issuecomment-2906317035
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
  # Patches desktop file/dbus service bypassing wrapped executable
  postPatch = ''
    substituteInPlace "resources/linux/org.nickvision.tubeconverter.desktop.in" \
      --replace-fail "@CMAKE_INSTALL_FULL_LIBDIR@/@PROJECT_NAME@/@OUTPUT_NAME@" \
                     "@PROJECT_NAME@"

    substituteInPlace "resources/linux/org.nickvision.tubeconverter.service.in" \
      --replace-fail "@CMAKE_INSTALL_FULL_LIBDIR@/@PROJECT_NAME@/@OUTPUT_NAME@" \
                     "@CMAKE_INSTALL_FULL_BINDIR@/@PROJECT_NAME@"
  '';
```

Implemented suggestion for the desktop file but the dbus file requires an absolute executable path to be usable. Otherwise, I made the commit message a bit more clear as well as adding a comment above the patch snippet for an explanation.

Force pushed and rebased on current master.
