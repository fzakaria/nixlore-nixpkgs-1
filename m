From: "Andrew Bruce" <me@andrewbruce.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] elixir-tools-nvim: fix credo-language-server
Date: Tue, 19 Dec 2023 21:21:41 +0000
Message-ID: <275505.patch.e762c23418c2@nixpkgs.nixlore.dev>
In-Reply-To: <275505@nixpkgs.nixlore.dev>
References: <275505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275505/commits/e762c23418c23c4a4a15ce6534357221e7f06b00
X-GitHub-Login: camelpunch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Credo language server gets broken by patchShebangs in its current form.

-S without a command in the path causes the 'elixir' part of this
shebang to be removed. This is because the following line defaults to
'true', which produces a blank string:

https://github.com/NixOS/nixpkgs/blob/b0d1fe9a32113e0269fae0ea6dd00e5604ccf6a9/pkgs/build-support/setup-hooks/patch-shebangs.sh#L91
---
 pkgs/applications/editors/vim/plugins/overrides.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index fe8ba4fe423f..3edd2c1abc58 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -476,6 +476,12 @@ self: super: {
     '';
   });
 
+  elixir-tools-nvim = super.elixir-tools-nvim.overrideAttrs {
+    fixupPhase = ''
+      patchShebangs $(find $out/bin/ -type f -not -name credo-language-server)
+    '';
+  };
+
   executor-nvim = super.executor-nvim.overrideAttrs {
     dependencies = with self; [ nui-nvim ];
   };
