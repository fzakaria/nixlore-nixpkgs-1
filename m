From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] rl-2611.section.md: document pytestCheckHook prioritising installed modules
Date: Wed, 18 Jun 2025 13:02:37 +0000
Message-ID: <417836.patch.dc991e8f6730@nixpkgs.nixlore.dev>
In-Reply-To: <417836@nixpkgs.nixlore.dev>
References: <417836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417836/commits/dc991e8f6730be78b0afb6a09cec2672f848519b
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/release-notes/rl-2611.section.md | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
index 863f2ceaba9b..8a6bcb9b3cbe 100644
--- a/doc/release-notes/rl-2611.section.md
+++ b/doc/release-notes/rl-2611.section.md
@@ -48,6 +48,10 @@
   By the time of this release, Homebrew will offer only limited [Tier 3](https://docs.brew.sh/Support-Tiers#tier-3) support for the platform, but MacPorts will likely continue to support it for a long time.
   We also recommend users consider installing NixOS, which should continue to run on essentially all Intel Macs, especially after Apple stops security support for macOS 26 in 2028.
 
+- With the following changes, `pytestCheckHook` now prefer the installed module over the current working directory one:
+  - Invoke the `pytest` command directly instead of using `python3 -m pytest`, preventing Python from prepending the current working directory to `sys.path`.
+  - Take attribute/variable `pytestDefaultMode` and default it to `"importlib"` so that pytest imports the test modules without touching `sys.path`.
+
 - `bundlerApp` now sets `__structuredAttrs = true` for its result package.
   Out-of-tree packages passing `postBuild` to `bundlerApp` should examine if their `postBuild` commands are compatible with structured attributes.
 
