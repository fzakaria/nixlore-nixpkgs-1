From: "Pratham Patel" <prathampatel@thefossguy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] initialize and update COSMIC packages
Date: Sun, 29 Dec 2024 13:07:40 +0000
Message-ID: <369113.patch.4f94299e0a6a@nixpkgs.nixlore.dev>
In-Reply-To: <369113@nixpkgs.nixlore.dev>
References: <369113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369113/commits/4f94299e0a6a522a09913332dea00db5bca97501
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 - Switch from `makeBinaryWrapper` to `libcosmicAppHook`
 - Bump version of all cosmic packages to 'epoch-1.0.0-alpha.4'
 - Add 'thefossguy' to the maintainer for every updated package
 - Initialize `cosmic-idle`, `cosmic-player` and `cosmic-reader`
---
 pkgs/by-name/co/cosmic-applets/package.nix    |   55 +-
 pkgs/by-name/co/cosmic-applibrary/package.nix |   47 +-
 pkgs/by-name/co/cosmic-bg/package.nix         |   48 +-
 pkgs/by-name/co/cosmic-comp/package.nix       |   92 +-
 pkgs/by-name/co/cosmic-edit/package.nix       |   86 +-
 pkgs/by-name/co/cosmic-files/package.nix      |   74 +-
 pkgs/by-name/co/cosmic-greeter/package.nix    |   49 +-
 pkgs/by-name/co/cosmic-icons/package.nix      |   30 +-
 pkgs/by-name/co/cosmic-idle/package.nix       |   57 +
 pkgs/by-name/co/cosmic-launcher/package.nix   |   48 +-
 .../co/cosmic-notifications/package.nix       |   52 +-
 pkgs/by-name/co/cosmic-osd/package.nix        |   33 +-
 pkgs/by-name/co/cosmic-panel/package.nix      |   45 +-
 pkgs/by-name/co/cosmic-player/package.nix     |   73 +
 pkgs/by-name/co/cosmic-protocols/package.nix  |   25 +-
 pkgs/by-name/co/cosmic-randr/package.nix      |   23 +-
 pkgs/by-name/co/cosmic-reader/package.nix     |   37 +
 pkgs/by-name/co/cosmic-screenshot/package.nix |   29 +-
 pkgs/by-name/co/cosmic-session/package.nix    |   46 +-
 .../co/cosmic-settings-daemon/package.nix     |   33 +-
 pkgs/by-name/co/cosmic-settings/package.nix   |   73 +-
 pkgs/by-name/co/cosmic-store/package.nix      |   87 +-
 pkgs/by-name/co/cosmic-term/package.nix       |   72 +-
 pkgs/by-name/co/cosmic-wallpapers/package.nix |   49 +-
 .../co/cosmic-workspaces-epoch/package.nix    |   49 +-
 .../xd/xdg-desktop-portal-cosmic/Cargo.lock   | 8240 -----------------
 .../xd/xdg-desktop-portal-cosmic/package.nix  |   54 +-
 27 files changed, 647 insertions(+), 8959 deletions(-)
 create mode 100644 pkgs/by-name/co/cosmic-idle/package.nix
 create mode 100644 pkgs/by-name/co/cosmic-player/package.nix
 create mode 100644 pkgs/by-name/co/cosmic-reader/package.nix
 delete mode 100644 pkgs/by-name/xd/xdg-desktop-portal-cosmic/Cargo.lock

[nixlore: this patch is 272284 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/by-name/co/cosmic-applets/package.nix b/pkgs/by-name/co/cosmic-applets/package.nix
diff --git a/pkgs/by-name/co/cosmic-applibrary/package.nix b/pkgs/by-name/co/cosmic-applibrary/package.nix
diff --git a/pkgs/by-name/co/cosmic-bg/package.nix b/pkgs/by-name/co/cosmic-bg/package.nix
diff --git a/pkgs/by-name/co/cosmic-comp/package.nix b/pkgs/by-name/co/cosmic-comp/package.nix
diff --git a/pkgs/by-name/co/cosmic-edit/package.nix b/pkgs/by-name/co/cosmic-edit/package.nix
diff --git a/pkgs/by-name/co/cosmic-files/package.nix b/pkgs/by-name/co/cosmic-files/package.nix
diff --git a/pkgs/by-name/co/cosmic-greeter/package.nix b/pkgs/by-name/co/cosmic-greeter/package.nix
diff --git a/pkgs/by-name/co/cosmic-icons/package.nix b/pkgs/by-name/co/cosmic-icons/package.nix
diff --git a/pkgs/by-name/co/cosmic-idle/package.nix b/pkgs/by-name/co/cosmic-idle/package.nix
diff --git a/pkgs/by-name/co/cosmic-launcher/package.nix b/pkgs/by-name/co/cosmic-launcher/package.nix
diff --git a/pkgs/by-name/co/cosmic-notifications/package.nix b/pkgs/by-name/co/cosmic-notifications/package.nix
diff --git a/pkgs/by-name/co/cosmic-osd/package.nix b/pkgs/by-name/co/cosmic-osd/package.nix
diff --git a/pkgs/by-name/co/cosmic-panel/package.nix b/pkgs/by-name/co/cosmic-panel/package.nix
diff --git a/pkgs/by-name/co/cosmic-player/package.nix b/pkgs/by-name/co/cosmic-player/package.nix
diff --git a/pkgs/by-name/co/cosmic-protocols/package.nix b/pkgs/by-name/co/cosmic-protocols/package.nix
diff --git a/pkgs/by-name/co/cosmic-randr/package.nix b/pkgs/by-name/co/cosmic-randr/package.nix
diff --git a/pkgs/by-name/co/cosmic-reader/package.nix b/pkgs/by-name/co/cosmic-reader/package.nix
diff --git a/pkgs/by-name/co/cosmic-screenshot/package.nix b/pkgs/by-name/co/cosmic-screenshot/package.nix
diff --git a/pkgs/by-name/co/cosmic-session/package.nix b/pkgs/by-name/co/cosmic-session/package.nix
diff --git a/pkgs/by-name/co/cosmic-settings-daemon/package.nix b/pkgs/by-name/co/cosmic-settings-daemon/package.nix
diff --git a/pkgs/by-name/co/cosmic-settings/package.nix b/pkgs/by-name/co/cosmic-settings/package.nix
diff --git a/pkgs/by-name/co/cosmic-store/package.nix b/pkgs/by-name/co/cosmic-store/package.nix
diff --git a/pkgs/by-name/co/cosmic-term/package.nix b/pkgs/by-name/co/cosmic-term/package.nix
diff --git a/pkgs/by-name/co/cosmic-wallpapers/package.nix b/pkgs/by-name/co/cosmic-wallpapers/package.nix
diff --git a/pkgs/by-name/co/cosmic-workspaces-epoch/package.nix b/pkgs/by-name/co/cosmic-workspaces-epoch/package.nix
diff --git a/pkgs/by-name/xd/xdg-desktop-portal-cosmic/Cargo.lock b/pkgs/by-name/xd/xdg-desktop-portal-cosmic/Cargo.lock
diff --git a/pkgs/by-name/xd/xdg-desktop-portal-cosmic/package.nix b/pkgs/by-name/xd/xdg-desktop-portal-cosmic/package.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/4f94299e0a6a522a09913332dea00db5bca97501.patch
