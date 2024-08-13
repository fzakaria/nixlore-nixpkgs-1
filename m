From: "Thiago-Assis-T" <Thiago-Assis-T@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: statusnotifier-systray-gtk4
Date: Tue, 13 Aug 2024 04:53:01 +0000
Message-ID: <334000.c2285337249@nixpkgs.nixlore.dev>
In-Reply-To: <334000@nixpkgs.nixlore.dev>
References: <334000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/334000#issuecomment-2285337249
X-GitHub-Login: Thiago-Assis-T
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was unable to do it... I'll be waiting on a kind hearted soul to help me

```nix
{ lib, clangStdenv, source, gtk4, meson, ninja, pkg-config
, gobject-introspection ? false, vala ? false, gi-docgen ? false }:

clangStdenv.mkDerivation rec {
  pname = "statusnotifier-systray-gtk4";
  version = "0.1.0"; # Update to the correct version

  src = source;
  nativeBuildInputs = [ meson ninja pkg-config vala gi-docgen ];
  buildInputs = [ gtk4 gobject-introspection ];

  # Meson options
  mesonFlags = [ "-Dgir=false" "-Dvala=false" "-Ddocs=false" ];

  meta = with lib; {
    description =
      "A custom GTK4 widget for representing a system tray, designed for GTK-based desktop panels.";
    homepage = "https://codeberg.org/janetski/statusnotifier-systray-gtk4";
    license = licenses.mit; # Check and update if necessary
    maintainers = with maintainers; [ ];
    platforms = platforms.linux;
  };
}


```
