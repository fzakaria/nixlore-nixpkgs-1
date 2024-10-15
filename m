From: "Kaleo" <kaleocheng@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tailscale: symlink derper to the out/bin path
Date: Tue, 15 Oct 2024 10:19:52 +0000
Message-ID: <348749.patch.29314368770d@nixpkgs.nixlore.dev>
In-Reply-To: <348749@nixpkgs.nixlore.dev>
References: <348749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348749/commits/29314368770d88195003d3ccef8eca234beee6f8
X-GitHub-Login: kaleocheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/tailscale/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/tailscale/default.nix b/pkgs/servers/tailscale/default.nix
index c01b02914221..e51dd7974288 100644
--- a/pkgs/servers/tailscale/default.nix
+++ b/pkgs/servers/tailscale/default.nix
@@ -63,6 +63,7 @@ buildGoModule {
   postInstall = ''
     ln -s $out/bin/tailscaled $out/bin/tailscale
     moveToOutput "bin/derper" "$derper"
+    ln -s $derper/bin/derper $out/bin/derper
   '' + lib.optionalString stdenv.hostPlatform.isLinux ''
     wrapProgram $out/bin/tailscaled \
       --prefix PATH : ${lib.makeBinPath [ iproute2 iptables getent shadow ]} \
