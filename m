From: "lucc" <lucc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wrapNeovimUnstable: do not generate empty init.vim file
Date: Mon, 12 May 2025 21:33:28 +0000
Message-ID: <404061.c2874206254@nixpkgs.nixlore.dev>
In-Reply-To: <404061@nixpkgs.nixlore.dev>
References: <404061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404061#issuecomment-2874206254
X-GitHub-Login: lucc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@teto I updated the test.

I noticed the test `nvim_autowrap` which I think is broken since 61b61a20fc6ea7e478488d0014e38bda833f7080 (it was actually already broken before but it became very unclear by then).  I think the intention of the test is to check that no init file is generated at all and no -u option is added in the wrapper.  The change to fix this test could be 

~~~diff
diff --git a/pkgs/applications/editors/neovim/tests/default.nix b/pkgs/applications/editors/neovim/tests/default.nix
index 7b2159224a7f..e227ddf8a6be 100644
--- a/pkgs/applications/editors/neovim/tests/default.nix
+++ b/pkgs/applications/editors/neovim/tests/default.nix
@@ -326,7 +326,7 @@ pkgs.recurseIntoAttrs (rec {
 
   # having no RC generated should autodisable init.vim wrapping
   nvim_autowrap = runTest nvim_via_override ''
-    ! grep ${nvimShouldntWrap}/bin/nvim
+    ! grep -F -- ' -u' ${nvimShouldntWrap}/bin/nvim
   '';
 
   # system remote plugin manifest should be generated, deoplete should be usable
~~~

But that would contradict the assumption that a wrapped neovim should not read any other config apart from the one in the wrapper.  And if the -u option is missing the user config file wil be read.  What is the best solution here?
