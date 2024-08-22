From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] WIP: netlify-cli: 0.14.39 -> 0.21.2
Date: Thu, 22 Aug 2024 10:42:48 +0000
Message-ID: <336517.patch.e13ee0cc67e7@nixpkgs.nixlore.dev>
In-Reply-To: <336517@nixpkgs.nixlore.dev>
References: <336517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336517/commits/e13ee0cc67e72b73f0f9666c2e3513a4c9699528
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is currently stuck on TypeScript errors.
Maybe the lock file isn't processed correctly, and we end up with the
wrong versions?

Notes:

- This is based on the update.sh script, which itself had to be updated
- netlify-cli seems to use the upstream esbuild now
- Two versions of esbuild were brought in, specifically a dependency
  required a newer version than the direct dependency. We can only
  have one version of esbuild, because we ask for it to be treated
  as a "system dependency", of which we can have only one.
  I've picked the newer version.
---
 pkgs/development/tools/esbuild/netlify.nix    |   11 +-
 pkgs/development/web/netlify-cli/default.nix  |   14 +-
 pkgs/development/web/netlify-cli/generate.sh  |    2 +-
 .../web/netlify-cli/netlify-cli.json          |    8 +-
 .../web/netlify-cli/node-packages.nix         | 9264 ++++++++---------
 5 files changed, 4325 insertions(+), 4974 deletions(-)

[nixlore: this patch is 537378 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/tools/esbuild/netlify.nix b/pkgs/development/tools/esbuild/netlify.nix
diff --git a/pkgs/development/web/netlify-cli/default.nix b/pkgs/development/web/netlify-cli/default.nix
diff --git a/pkgs/development/web/netlify-cli/generate.sh b/pkgs/development/web/netlify-cli/generate.sh
diff --git a/pkgs/development/web/netlify-cli/netlify-cli.json b/pkgs/development/web/netlify-cli/netlify-cli.json
diff --git a/pkgs/development/web/netlify-cli/node-packages.nix b/pkgs/development/web/netlify-cli/node-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/e13ee0cc67e72b73f0f9666c2e3513a4c9699528.patch
