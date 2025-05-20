From: "Yaya" <github@uwu.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] gitlab: move to pkgs/by-name
Date: Tue, 20 May 2025 21:02:03 +0000
Message-ID: <409198.patch.d5f46af377f8@nixpkgs.nixlore.dev>
In-Reply-To: <409198@nixpkgs.nixlore.dev>
References: <409198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409198/commits/d5f46af377f8707b9aaa6ef186ad54994d1bb06a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 4a1bbbba52df8734df447e840e68602c5745179a)
---
 .../Remove-unsupported-database-names.patch   |    79 -
 .../version-management/gitlab/data.json       |    15 -
 .../version-management/gitlab/default.nix     |   317 -
 .../gitlab/gitlab-workhorse/default.nix       |    37 -
 .../gitlab/remove-hardcoded-locations.patch   |   217 -
 .../gitlab/reset_token.rake                   |    43 -
 .../version-management/gitlab/rubyEnv/Gemfile |   762 --
 .../gitlab/rubyEnv/Gemfile.lock               |  2433 ----
 .../gitlab/rubyEnv/gemset.nix                 | 10015 ----------------
 .../version-management/gitlab/update.py       |   421 -
 .../Remove-unsupported-database-names.patch   |    79 +
 pkgs/by-name/gi/gitlab/data.json              |    15 +
 .../gi/gitlab/gitlab-workhorse/default.nix    |    37 +
 pkgs/by-name/gi/gitlab/package.nix            |   317 +
 .../gitlab/remove-hardcoded-locations.patch   |   217 +
 pkgs/by-name/gi/gitlab/reset_token.rake       |    43 +
 pkgs/by-name/gi/gitlab/rubyEnv/Gemfile        |   762 ++
 pkgs/by-name/gi/gitlab/rubyEnv/Gemfile.lock   |  2433 ++++
 pkgs/by-name/gi/gitlab/rubyEnv/gemset.nix     | 10015 ++++++++++++++++
 pkgs/by-name/gi/gitlab/update.py              |   421 +
 pkgs/top-level/all-packages.nix               |     5 +-
 21 files changed, 14341 insertions(+), 14342 deletions(-)
 delete mode 100644 pkgs/applications/version-management/gitlab/Remove-unsupported-database-names.patch
 delete mode 100644 pkgs/applications/version-management/gitlab/data.json
 delete mode 100644 pkgs/applications/version-management/gitlab/default.nix
 delete mode 100644 pkgs/applications/version-management/gitlab/gitlab-workhorse/default.nix
 delete mode 100644 pkgs/applications/version-management/gitlab/remove-hardcoded-locations.patch
 delete mode 100644 pkgs/applications/version-management/gitlab/reset_token.rake
 delete mode 100644 pkgs/applications/version-management/gitlab/rubyEnv/Gemfile
 delete mode 100644 pkgs/applications/version-management/gitlab/rubyEnv/Gemfile.lock
 delete mode 100644 pkgs/applications/version-management/gitlab/rubyEnv/gemset.nix
 delete mode 100755 pkgs/applications/version-management/gitlab/update.py
 create mode 100644 pkgs/by-name/gi/gitlab/Remove-unsupported-database-names.patch
 create mode 100644 pkgs/by-name/gi/gitlab/data.json
 create mode 100644 pkgs/by-name/gi/gitlab/gitlab-workhorse/default.nix
 create mode 100644 pkgs/by-name/gi/gitlab/package.nix
 create mode 100644 pkgs/by-name/gi/gitlab/remove-hardcoded-locations.patch
 create mode 100644 pkgs/by-name/gi/gitlab/reset_token.rake
 create mode 100644 pkgs/by-name/gi/gitlab/rubyEnv/Gemfile
 create mode 100644 pkgs/by-name/gi/gitlab/rubyEnv/Gemfile.lock
 create mode 100644 pkgs/by-name/gi/gitlab/rubyEnv/gemset.nix
 create mode 100755 pkgs/by-name/gi/gitlab/update.py

[nixlore: this patch is 755077 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/applications/version-management/gitlab/Remove-unsupported-database-names.patch b/pkgs/applications/version-management/gitlab/Remove-unsupported-database-names.patch
diff --git a/pkgs/applications/version-management/gitlab/data.json b/pkgs/applications/version-management/gitlab/data.json
diff --git a/pkgs/applications/version-management/gitlab/default.nix b/pkgs/applications/version-management/gitlab/default.nix
diff --git a/pkgs/applications/version-management/gitlab/gitlab-workhorse/default.nix b/pkgs/applications/version-management/gitlab/gitlab-workhorse/default.nix
diff --git a/pkgs/applications/version-management/gitlab/remove-hardcoded-locations.patch b/pkgs/applications/version-management/gitlab/remove-hardcoded-locations.patch
diff --git a/pkgs/applications/version-management/gitlab/reset_token.rake b/pkgs/applications/version-management/gitlab/reset_token.rake
diff --git a/pkgs/applications/version-management/gitlab/rubyEnv/Gemfile b/pkgs/applications/version-management/gitlab/rubyEnv/Gemfile
diff --git a/pkgs/applications/version-management/gitlab/rubyEnv/Gemfile.lock b/pkgs/applications/version-management/gitlab/rubyEnv/Gemfile.lock
diff --git a/pkgs/applications/version-management/gitlab/rubyEnv/gemset.nix b/pkgs/applications/version-management/gitlab/rubyEnv/gemset.nix
diff --git a/pkgs/applications/version-management/gitlab/update.py b/pkgs/applications/version-management/gitlab/update.py
diff --git a/pkgs/by-name/gi/gitlab/Remove-unsupported-database-names.patch b/pkgs/by-name/gi/gitlab/Remove-unsupported-database-names.patch
diff --git a/pkgs/by-name/gi/gitlab/data.json b/pkgs/by-name/gi/gitlab/data.json
diff --git a/pkgs/by-name/gi/gitlab/gitlab-workhorse/default.nix b/pkgs/by-name/gi/gitlab/gitlab-workhorse/default.nix
diff --git a/pkgs/by-name/gi/gitlab/package.nix b/pkgs/by-name/gi/gitlab/package.nix
diff --git a/pkgs/by-name/gi/gitlab/remove-hardcoded-locations.patch b/pkgs/by-name/gi/gitlab/remove-hardcoded-locations.patch
diff --git a/pkgs/by-name/gi/gitlab/reset_token.rake b/pkgs/by-name/gi/gitlab/reset_token.rake
diff --git a/pkgs/by-name/gi/gitlab/rubyEnv/Gemfile b/pkgs/by-name/gi/gitlab/rubyEnv/Gemfile
diff --git a/pkgs/by-name/gi/gitlab/rubyEnv/Gemfile.lock b/pkgs/by-name/gi/gitlab/rubyEnv/Gemfile.lock
diff --git a/pkgs/by-name/gi/gitlab/rubyEnv/gemset.nix b/pkgs/by-name/gi/gitlab/rubyEnv/gemset.nix
diff --git a/pkgs/by-name/gi/gitlab/update.py b/pkgs/by-name/gi/gitlab/update.py
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/d5f46af377f8707b9aaa6ef186ad54994d1bb06a.patch
