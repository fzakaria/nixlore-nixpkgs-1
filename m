From: "gileri" <e+pgp9225@linuxw.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] tt-rss: Add feediron to tests
Date: Mon, 23 Dec 2024 19:58:03 +0000
Message-ID: <367736.patch.57fb17649b22@nixpkgs.nixlore.dev>
In-Reply-To: <367736@nixpkgs.nixlore.dev>
References: <367736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367736/commits/57fb17649b22bf6e39d15dcc9d8a8e809fe1f3cc
X-GitHub-Login: gileri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/web-apps/tt-rss.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/nixos/tests/web-apps/tt-rss.nix b/nixos/tests/web-apps/tt-rss.nix
index af9753bd138e..1dc2daf535d7 100644
--- a/nixos/tests/web-apps/tt-rss.nix
+++ b/nixos/tests/web-apps/tt-rss.nix
@@ -12,6 +12,12 @@ import ../make-test-python.nix (
           selfUrlPath = "http://localhost/";
           pluginPackages = with pkgs; [
             tt-rss-plugin-auth-ldap
+            tt-rss-plugin-feediron
+          ];
+          plugins = [
+            "auth_internal"
+            "feediron"
+            "note"
           ];
           singleUserMode = true;
           themePackages = with pkgs; [ tt-rss-theme-feedly ];
@@ -33,7 +39,7 @@ import ../make-test-python.nix (
       assert "feedly" in preference_page
 
       plugins = json.loads(machine.succeed(f"curl -sSfL --cookie cjar --cookie-jar cjar 'http://localhost/backend.php' -X POST --data-raw 'op=Pref_Prefs&method=getPluginsList&csrf_token={csrf_token}'"))["plugins"]
-      expected_plugins = ["auth_ldap"];
+      expected_plugins = ["auth_internal", "auth_ldap", "feediron", "note"];
       found_plugins = [p["name"] for p in plugins if p["name"] in expected_plugins]
       assert len(found_plugins) == len(expected_plugins), f"Expected plugins {expected_plugins}, found {found_plugins}"
     '';
