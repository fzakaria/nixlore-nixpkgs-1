From: "Jules Aguillon" <jules@j3s.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] notmuch: Fix RUBYLIB path in the Vim plugin
Date: Tue, 17 Jun 2025 16:06:46 +0000
Message-ID: <417595.patch.0fff4d18d97e@nixpkgs.nixlore.dev>
In-Reply-To: <417595@nixpkgs.nixlore.dev>
References: <417595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417595/commits/0fff4d18d97e2853023a9667b452c3463625eb16
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was pointing to the wrong location since 0082fde.

(cherry picked from commit add8c2c3fb458bd36c4193dde2cc98fe32033cd5)
---
 pkgs/applications/networking/mailreaders/notmuch/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/mailreaders/notmuch/default.nix b/pkgs/applications/networking/mailreaders/notmuch/default.nix
index b4570d58434b..0535199e31e7 100644
--- a/pkgs/applications/networking/mailreaders/notmuch/default.nix
+++ b/pkgs/applications/networking/mailreaders/notmuch/default.nix
@@ -190,7 +190,7 @@ stdenv.mkDerivation (finalAttrs: {
       PLUG=$vim/share/vim-plugins/notmuch/plugin/notmuch.vim
       cat >> $PLUG << EOF
         let \$GEM_PATH=\$GEM_PATH . ":${finalAttrs.passthru.gemEnv}/${ruby.gemPath}"
-        let \$RUBYLIB=\$RUBYLIB . ":$vim/${ruby.libPath}/${ruby.system}"
+        let \$RUBYLIB=\$RUBYLIB . ":$out/${ruby.libPath}/${ruby.system}"
         if has('nvim')
       EOF
       for gem in ${finalAttrs.passthru.gemEnv}/${ruby.gemPath}/gems/*/lib; do
