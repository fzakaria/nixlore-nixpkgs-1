From: "A1ca7raz" <7345998+A1ca7raz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] homepage-dashboard: allow server read hostname from environment
Date: Wed, 28 Feb 2024 16:24:04 +0000
Message-ID: <292114.patch.8ae4d37b4353@nixpkgs.nixlore.dev>
In-Reply-To: <292114@nixpkgs.nixlore.dev>
References: <292114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292114/commits/8ae4d37b43538364277783a6f0767217dfbd4343
X-GitHub-Login: A1ca7raz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../allow_env_hostname.patch                  | 30 +++++++++++++++++++
 pkgs/servers/homepage-dashboard/default.nix   |  2 ++
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/servers/homepage-dashboard/allow_env_hostname.patch

diff --git a/pkgs/servers/homepage-dashboard/allow_env_hostname.patch b/pkgs/servers/homepage-dashboard/allow_env_hostname.patch
new file mode 100644
index 000000000000..c0c89a64329d
--- /dev/null
+++ b/pkgs/servers/homepage-dashboard/allow_env_hostname.patch
@@ -0,0 +1,30 @@
+--- a/server.js
++++ b/server.js
+@@ -24,14 +24,16 @@ const server = http.createServer(async (req, res) => {
+   }
+ })
+ const currentPort = parseInt(process.env.PORT, 10) || 3000
++const hostname = process.env.HOSTNAME || 'localhost'
++const listenIP = process.env.LISTEN_IP || '0.0.0.0'
+ 
+-server.listen(currentPort, (err) => {
++server.listen(currentPort, listenIP, (err) => {
+   if (err) {
+     console.error("Failed to start server", err)
+     process.exit(1)
+   }
+   const nextServer = new NextServer({
+-    hostname: 'localhost',
++    hostname,
+     port: currentPort,
+     dir: path.join(__dirname),
+     dev: false,
+@@ -40,6 +42,5 @@ server.listen(currentPort, (err) => {
+   })
+   handler = nextServer.getRequestHandler()
+ 
+-  console.log("Listening on port", currentPort)
++  console.log(`Listening on ${listenIP}:${currentPort}`)
+ })
+-    
+\ No newline at end of file
diff --git a/pkgs/servers/homepage-dashboard/default.nix b/pkgs/servers/homepage-dashboard/default.nix
index 7a28803df611..6ad09038da59 100644
--- a/pkgs/servers/homepage-dashboard/default.nix
+++ b/pkgs/servers/homepage-dashboard/default.nix
@@ -44,6 +44,8 @@ buildNpmPackage rec {
   '';
 
   postBuild = ''
+    # Allow standalone program read HOSTNAME from env
+    patch -p1 .next/standalone/server.js -i ${./allow_env_hostname.patch}
     # Add a shebang to the server js file, then patch the shebang.
     sed -i '1s|^|#!/usr/bin/env node\n|' .next/standalone/server.js
     patchShebangs .next/standalone/server.js
