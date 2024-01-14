From: "traxys" <quentin+dev@familleboyer.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/rspamd: Disable sandboxed documentation build
Date: Sun, 14 Jan 2024 18:25:22 +0000
Message-ID: <280989.patch.5b224d38dad2@nixpkgs.nixlore.dev>
In-Reply-To: <280989@nixpkgs.nixlore.dev>
References: <280989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280989/commits/5b224d38dad2a5d2d9ea0c3c609ed7a71bfc0d61
X-GitHub-Login: traxys
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The default value for
`services.rspamd.workers.<name>.bindSockets.*.group` is
`config.services.rspamd.group`
---
 nixos/modules/services/mail/rspamd.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/mail/rspamd.nix b/nixos/modules/services/mail/rspamd.nix
index ca88d8122179..26c93d909db4 100644
--- a/nixos/modules/services/mail/rspamd.nix
+++ b/nixos/modules/services/mail/rspamd.nix
@@ -221,6 +221,8 @@ let
 in
 
 {
+  meta.buildDocsInSandbox = false;
+
   ###### interface
 
   options = {
