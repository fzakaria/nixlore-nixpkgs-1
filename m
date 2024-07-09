From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/macos-builder.nix: Explain why we keep it stateless
Date: Tue, 09 Jul 2024 00:02:59 +0000
Message-ID: <325674.patch.03269779b783@nixpkgs.nixlore.dev>
In-Reply-To: <325674@nixpkgs.nixlore.dev>
References: <325674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325674/commits/03269779b78352aaa00d9cb998d91b81ff324aee
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/profiles/macos-builder.nix | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/profiles/macos-builder.nix b/nixos/modules/profiles/macos-builder.nix
index 2395cf19331e..d8eccf2a3430 100644
--- a/nixos/modules/profiles/macos-builder.nix
+++ b/nixos/modules/profiles/macos-builder.nix
@@ -197,8 +197,19 @@ in
       nixos.revision = null;
 
       stateVersion = lib.mkDefault (throw ''
-        The macOS linux builder should not need a stateVersion to be set, but a module
-        has accessed stateVersion nonetheless.
+        The macOS linux builder is designed to have a stateless NixOS
+        configuration internally, i.e. without a stateVersion to be set, but a
+        module has accessed stateVersion nonetheless.
+
+        By avoiding stateVersion, the builder can be updated without needing to
+        update the stateVersion in the configuration. This is important because
+        the linux builder is meant to be very easy to use and update.
+        The error message you're seeing is a safeguard that gives us an
+        opportunity to fix the problem and make the right decision for all its
+        users.
+
+        Troubleshooting & resolution
+
         Please inspect the trace of the following command to figure out which module
         has a dependency on stateVersion.
 
