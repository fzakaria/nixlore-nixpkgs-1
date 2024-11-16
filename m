From: "John Titor" <50095635+JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cosmic-packages: move to new cargo fetcher
Date: Sat, 16 Nov 2024 18:54:19 +0000
Message-ID: <356539.patch.f4e9a21c0f5f@nixpkgs.nixlore.dev>
In-Reply-To: <356539@nixpkgs.nixlore.dev>
References: <356539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356539/commits/f4e9a21c0f5f5c3544b29c562d98c0d8842f8d0d
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cosmic-applibrary/Cargo.lock  | 5678 ------------
 pkgs/by-name/co/cosmic-applibrary/package.nix |   19 +-
 pkgs/by-name/co/cosmic-bg/Cargo.lock          | 2108 -----
 pkgs/by-name/co/cosmic-bg/package.nix         |   11 +-
 pkgs/by-name/co/cosmic-comp/Cargo.lock        | 6684 --------------
 pkgs/by-name/co/cosmic-comp/package.nix       |   22 +-
 pkgs/by-name/co/cosmic-design-demo/Cargo.lock | 5460 -----------
 .../by-name/co/cosmic-design-demo/package.nix |   20 +-
 pkgs/by-name/co/cosmic-edit/Cargo.lock        | 7640 ----------------
 pkgs/by-name/co/cosmic-edit/package.nix       |   21 +-
 pkgs/by-name/co/cosmic-files/Cargo.lock       | 7251 ---------------
 pkgs/by-name/co/cosmic-files/package.nix      |   21 +-
 pkgs/by-name/co/cosmic-greeter/Cargo.lock     | 6033 ------------
 pkgs/by-name/co/cosmic-greeter/package.nix    |   21 +-
 pkgs/by-name/co/cosmic-launcher/Cargo.lock    | 6555 -------------
 pkgs/by-name/co/cosmic-launcher/package.nix   |   20 +-
 .../co/cosmic-notifications/Cargo.lock        | 6186 -------------
 .../co/cosmic-notifications/package.nix       |   21 +-
 pkgs/by-name/co/cosmic-osd/Cargo.lock         | 5672 ------------
 pkgs/by-name/co/cosmic-osd/package.nix        |   21 +-
 pkgs/by-name/co/cosmic-panel/Cargo.lock       | 3183 -------
 pkgs/by-name/co/cosmic-panel/package.nix      |   14 +-
 pkgs/by-name/co/cosmic-randr/Cargo.lock       | 1153 ---
 pkgs/by-name/co/cosmic-randr/package.nix      |    8 +-
 pkgs/by-name/co/cosmic-session/Cargo.lock     | 1787 ----
 pkgs/by-name/co/cosmic-session/package.nix    |    9 +-
 .../co/cosmic-settings-daemon/Cargo.lock      | 5521 -----------
 .../co/cosmic-settings-daemon/package.nix     |   19 +-
 pkgs/by-name/co/cosmic-settings/Cargo.lock    | 8122 -----------------
 pkgs/by-name/co/cosmic-settings/package.nix   |   26 +-
 pkgs/by-name/co/cosmic-store/Cargo.lock       | 7362 ---------------
 pkgs/by-name/co/cosmic-store/package.nix      |   19 +-
 pkgs/by-name/co/cosmic-term/Cargo.lock        | 7363 ---------------
 pkgs/by-name/co/cosmic-term/package.nix       |   21 +-
 .../co/cosmic-workspaces-epoch/Cargo.lock     | 5930 ------------
 .../co/cosmic-workspaces-epoch/package.nix    |   20 +-
 36 files changed, 36 insertions(+), 99985 deletions(-)
 delete mode 100644 pkgs/by-name/co/cosmic-applibrary/Cargo.lock
 delete mode 100644 pkgs/by-name/co/cosmic-bg/Cargo.lock
 delete mode 100644 pkgs/by-name/co/cosmic-comp/Cargo.lock
 delete mode 100644 pkgs/by-name/co/cosmic-design-demo/Cargo.lock
 delete mode 100644 pkgs/by-name/co/cosmic-edit/Cargo.lock
 delete mode 100644 pkgs/by-name/co/cosmic-files/Cargo.lock
 delete mode 100644 pkgs/by-name/co/cosmic-greeter/Cargo.lock
 delete mode 100644 pkgs/by-name/co/cosmic-launcher/Cargo.lock
 delete mode 100644 pkgs/by-name/co/cosmic-notifications/Cargo.lock
 delete mode 100644 pkgs/by-name/co/cosmic-osd/Cargo.lock
 delete mode 100644 pkgs/by-name/co/cosmic-panel/Cargo.lock
 delete mode 100644 pkgs/by-name/co/cosmic-randr/Cargo.lock
 delete mode 100644 pkgs/by-name/co/cosmic-session/Cargo.lock
 delete mode 100644 pkgs/by-name/co/cosmic-settings-daemon/Cargo.lock
 delete mode 100644 pkgs/by-name/co/cosmic-settings/Cargo.lock
 delete mode 100644 pkgs/by-name/co/cosmic-store/Cargo.lock
 delete mode 100644 pkgs/by-name/co/cosmic-term/Cargo.lock
 delete mode 100644 pkgs/by-name/co/cosmic-workspaces-epoch/Cargo.lock

[nixlore: this patch is 2584592 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/by-name/co/cosmic-applibrary/Cargo.lock b/pkgs/by-name/co/cosmic-applibrary/Cargo.lock
diff --git a/pkgs/by-name/co/cosmic-applibrary/package.nix b/pkgs/by-name/co/cosmic-applibrary/package.nix
diff --git a/pkgs/by-name/co/cosmic-bg/Cargo.lock b/pkgs/by-name/co/cosmic-bg/Cargo.lock
diff --git a/pkgs/by-name/co/cosmic-bg/package.nix b/pkgs/by-name/co/cosmic-bg/package.nix
diff --git a/pkgs/by-name/co/cosmic-comp/Cargo.lock b/pkgs/by-name/co/cosmic-comp/Cargo.lock
diff --git a/pkgs/by-name/co/cosmic-comp/package.nix b/pkgs/by-name/co/cosmic-comp/package.nix
diff --git a/pkgs/by-name/co/cosmic-design-demo/Cargo.lock b/pkgs/by-name/co/cosmic-design-demo/Cargo.lock
diff --git a/pkgs/by-name/co/cosmic-design-demo/package.nix b/pkgs/by-name/co/cosmic-design-demo/package.nix
diff --git a/pkgs/by-name/co/cosmic-edit/Cargo.lock b/pkgs/by-name/co/cosmic-edit/Cargo.lock
diff --git a/pkgs/by-name/co/cosmic-edit/package.nix b/pkgs/by-name/co/cosmic-edit/package.nix
diff --git a/pkgs/by-name/co/cosmic-files/Cargo.lock b/pkgs/by-name/co/cosmic-files/Cargo.lock
diff --git a/pkgs/by-name/co/cosmic-files/package.nix b/pkgs/by-name/co/cosmic-files/package.nix
diff --git a/pkgs/by-name/co/cosmic-greeter/Cargo.lock b/pkgs/by-name/co/cosmic-greeter/Cargo.lock
diff --git a/pkgs/by-name/co/cosmic-greeter/package.nix b/pkgs/by-name/co/cosmic-greeter/package.nix
diff --git a/pkgs/by-name/co/cosmic-launcher/Cargo.lock b/pkgs/by-name/co/cosmic-launcher/Cargo.lock
diff --git a/pkgs/by-name/co/cosmic-launcher/package.nix b/pkgs/by-name/co/cosmic-launcher/package.nix
diff --git a/pkgs/by-name/co/cosmic-notifications/Cargo.lock b/pkgs/by-name/co/cosmic-notifications/Cargo.lock
diff --git a/pkgs/by-name/co/cosmic-notifications/package.nix b/pkgs/by-name/co/cosmic-notifications/package.nix
diff --git a/pkgs/by-name/co/cosmic-osd/Cargo.lock b/pkgs/by-name/co/cosmic-osd/Cargo.lock
diff --git a/pkgs/by-name/co/cosmic-osd/package.nix b/pkgs/by-name/co/cosmic-osd/package.nix
diff --git a/pkgs/by-name/co/cosmic-panel/Cargo.lock b/pkgs/by-name/co/cosmic-panel/Cargo.lock
diff --git a/pkgs/by-name/co/cosmic-panel/package.nix b/pkgs/by-name/co/cosmic-panel/package.nix
diff --git a/pkgs/by-name/co/cosmic-randr/Cargo.lock b/pkgs/by-name/co/cosmic-randr/Cargo.lock
diff --git a/pkgs/by-name/co/cosmic-randr/package.nix b/pkgs/by-name/co/cosmic-randr/package.nix
diff --git a/pkgs/by-name/co/cosmic-session/Cargo.lock b/pkgs/by-name/co/cosmic-session/Cargo.lock
diff --git a/pkgs/by-name/co/cosmic-session/package.nix b/pkgs/by-name/co/cosmic-session/package.nix
diff --git a/pkgs/by-name/co/cosmic-settings-daemon/Cargo.lock b/pkgs/by-name/co/cosmic-settings-daemon/Cargo.lock
diff --git a/pkgs/by-name/co/cosmic-settings-daemon/package.nix b/pkgs/by-name/co/cosmic-settings-daemon/package.nix
diff --git a/pkgs/by-name/co/cosmic-settings/Cargo.lock b/pkgs/by-name/co/cosmic-settings/Cargo.lock
diff --git a/pkgs/by-name/co/cosmic-settings/package.nix b/pkgs/by-name/co/cosmic-settings/package.nix
diff --git a/pkgs/by-name/co/cosmic-store/Cargo.lock b/pkgs/by-name/co/cosmic-store/Cargo.lock
diff --git a/pkgs/by-name/co/cosmic-store/package.nix b/pkgs/by-name/co/cosmic-store/package.nix
diff --git a/pkgs/by-name/co/cosmic-term/Cargo.lock b/pkgs/by-name/co/cosmic-term/Cargo.lock
diff --git a/pkgs/by-name/co/cosmic-term/package.nix b/pkgs/by-name/co/cosmic-term/package.nix
diff --git a/pkgs/by-name/co/cosmic-workspaces-epoch/Cargo.lock b/pkgs/by-name/co/cosmic-workspaces-epoch/Cargo.lock
diff --git a/pkgs/by-name/co/cosmic-workspaces-epoch/package.nix b/pkgs/by-name/co/cosmic-workspaces-epoch/package.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/f4e9a21c0f5f5c3544b29c562d98c0d8842f8d0d.patch
