From: =?utf-8?q?Tristan_Dani=C3=ABl_Maat?= <tm@tlater.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] crowdsec: Correctly add upstream systemd service to outputs
Date: Tue, 28 Jan 2025 17:10:16 +0000
Message-ID: <377593.patch.06b47bf4d00d@nixpkgs.nixlore.dev>
In-Reply-To: <377593@nixpkgs.nixlore.dev>
References: <377593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377593/commits/06b47bf4d00d45ec6da1bf4c8a7394896d71ea4f
X-GitHub-Login: TLATER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cr/crowdsec/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/cr/crowdsec/package.nix b/pkgs/by-name/cr/crowdsec/package.nix
index 4c3a030b9e34..6dd3b25da063 100644
--- a/pkgs/by-name/cr/crowdsec/package.nix
+++ b/pkgs/by-name/cr/crowdsec/package.nix
@@ -42,6 +42,10 @@ buildGoModule rec {
     mkdir -p $out/share/crowdsec
     cp -r ./config $out/share/crowdsec/
 
+    mkdir -p $out/lib/systemd/system
+    substitute ./config/crowdsec.service $out/lib/systemd/system/crowdsec.service \
+      --replace-fail /usr/local $out
+
     installShellCompletion --cmd cscli \
       --bash <($out/bin/cscli completion bash) \
       --fish <($out/bin/cscli completion fish) \
