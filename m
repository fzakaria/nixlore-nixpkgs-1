From: "datafoo" <34766150+datafoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] mosquitto: use `hash` attribute for SRI hashes
Date: Fri, 18 Oct 2024 07:40:21 +0000
Message-ID: <349473.patch.b48b48ac58e4@nixpkgs.nixlore.dev>
In-Reply-To: <349473@nixpkgs.nixlore.dev>
References: <349473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349473/commits/b48b48ac58e4d58d72af55949459bd62e7fd1b31
X-GitHub-Login: datafoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://nixos.org/manual/nixpkgs/unstable/#fetchfromgithub and
https://nixos.org/manual/nixpkgs/unstable/#sec-pkgs-fetchers-fetchurl-inputs

> It is recommended that you use the hash attribute instead of the other
hash-specific attributes that exist for backwards compatibility.
---
 pkgs/servers/mqtt/mosquitto/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/mqtt/mosquitto/default.nix b/pkgs/servers/mqtt/mosquitto/default.nix
index 3c3a6199f7b5..b07084ab9676 100644
--- a/pkgs/servers/mqtt/mosquitto/default.nix
+++ b/pkgs/servers/mqtt/mosquitto/default.nix
@@ -36,7 +36,7 @@ stdenv.mkDerivation rec {
     owner = "eclipse";
     repo = pname;
     rev = "v${version}";
-    sha256 = "sha256-Vs0blV2IhnlEAm0WtOartz+0vLesJfp78FNJCivRxHk=";
+    hash = "sha256-Vs0blV2IhnlEAm0WtOartz+0vLesJfp78FNJCivRxHk=";
   };
 
   patches = lib.optionals stdenv.hostPlatform.isDarwin [
