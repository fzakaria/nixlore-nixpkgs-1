From: "Qyriad" <qyriad@qyriad.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] prev: per-review: reword comment regarding logging of implicit hooks
Date: Tue, 20 Feb 2024 01:08:19 +0000
Message-ID: <290081.patch.ff372db9b4e4@nixpkgs.nixlore.dev>
In-Reply-To: <290081@nixpkgs.nixlore.dev>
References: <290081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290081/commits/ff372db9b4e4eab33bf2c48a2d4ee8c644fe4f78
X-GitHub-Login: Qyriad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Addresses the following review comment: https://github.com/NixOS/nixpkgs/pull/290081#discussion_r1503503065

This will be squashed into the previous commit pending review.

Co-authored-by: Philip Taron <philip.taron@gmail.com>
---
 pkgs/stdenv/generic/setup.sh | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
index f6fde45aee65..efd3c8c36e12 100644
--- a/pkgs/stdenv/generic/setup.sh
+++ b/pkgs/stdenv/generic/setup.sh
@@ -51,8 +51,8 @@ getAllOutputNames() {
 # Hook handling.
 
 # Log a hook, to be run before the hook is actually called.
-# logging for "implicit" hooks -- the ones specified directly
-# in derivation's arguments -- is done in _callImplicitHook instead.
+# This only logs explicit hooks; "implicit" hooks, those specified directly
+# in a derivation's arguments, are logged in `_callImplicitHook` instead.
 _logHook() {
     local hookKind="$1"
     local hookExpr="$2"
