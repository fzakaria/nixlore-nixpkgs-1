From: "fleaz" <mail@felixbreidenstein.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/tests/frigate: Add check for unauthenticated API
Date: Sat, 04 Jan 2025 00:31:52 +0000
Message-ID: <370762.patch.22581ea9b569@nixpkgs.nixlore.dev>
In-Reply-To: <370762@nixpkgs.nixlore.dev>
References: <370762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370762/commits/22581ea9b5693cc53bb75795857f9d092dc71487
X-GitHub-Login: fleaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/frigate.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/nixos/tests/frigate.nix b/nixos/tests/frigate.nix
index 156d8d8cf916..5e6267512ad2 100644
--- a/nixos/tests/frigate.nix
+++ b/nixos/tests/frigate.nix
@@ -66,9 +66,12 @@ import ./make-test-python.nix (
       # login and store session
       machine.log(machine.succeed(f"http --check-status --session=frigate post http://localhost/api/login user=admin password={password}"))
 
-      # make authenticated api requested
+      # make authenticated api request
       machine.log(machine.succeed("http --check-status --session=frigate get http://localhost/api/version"))
 
+      # make unauthenticated api request
+      machine.log(machine.succeed("http --check-status get http://localhost:5000/api/version"))
+
       # wait for a recording to appear
       machine.wait_for_file("/var/cache/frigate/test@*.mp4")
     '';
