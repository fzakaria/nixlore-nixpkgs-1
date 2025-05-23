From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] superfile: 1.2.1 -> 1.3.1
Date: Fri, 23 May 2025 20:52:08 +0000
Message-ID: <410196.r2865691457@nixpkgs.nixlore.dev>
In-Reply-To: <410196@nixpkgs.nixlore.dev>
References: <410196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410196#pullrequestreview-2865691457
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Any reason to not use `writetableTmpDirAsHomeHook` in `nativeCheckInputs`?

ps: Wow that is a great tool!

diff to test writetableTmpDirAsHomeHook
```diff
--              TeaUpdateWithErrCheck(t, &m, tea.KeyMsg{Type: tea.KeyEnter})
--              assert.True(t, m.promptModal.LastActionSucceeded(), "cd using tilde should work")
--              assert.Equal(t, xdg.Home, m.getFocusedFilePanel().location)
-       })
- 
-       t.Run("open Panel", func(t *testing.T) {
-@@ -178,26 +172,19 @@ func TestModel_Update_Prompt(t *testing.T) {
- 
-               m.closeFilePanel()
- 
--              TeaUpdateWithErrCheck(t, &m, utils.TeaRuneKeyMsg(prompt.OpenCommand+" ~"))
--              TeaUpdateWithErrCheck(t, &m, tea.KeyMsg{Type: tea.KeyEnter})
--              assert.True(t, m.promptModal.LastActionSucceeded(), "open using tilde should work")
--              assert.Equal(t, xdg.Home, m.getFocusedFilePanel().location)
--
--              m.closeFilePanel()
--
-               // Note : resolving shell subsitution is flaky in windows.
--              TeaUpdateWithErrCheck(t, &m, utils.TeaRuneKeyMsg(prompt.OpenCommand+" ${HOME}"))
-+              TeaUpdateWithErrCheck(t, &m, utils.TeaRuneKeyMsg(prompt.OpenCommand+" ${PWD}/.."))
-               TeaUpdateWithErrCheck(t, &m, tea.KeyMsg{Type: tea.KeyEnter})
-               assert.True(t, m.promptModal.LastActionSucceeded(), "open using variable substitution should work")
--              assert.Equal(t, xdg.Home, m.getFocusedFilePanel().location)
-+              assert.Equal(t, "/build/source/src", m.getFocusedFilePanel().location)
- 
-               m.closeFilePanel()
- 
-               // Note : resolving shell subsitution is flaky in windows.
--              TeaUpdateWithErrCheck(t, &m, utils.TeaRuneKeyMsg(prompt.OpenCommand+" $(echo \"~\")"))
-+              TeaUpdateWithErrCheck(t, &m, utils.TeaRuneKeyMsg(prompt.OpenCommand+" $(echo \"/build\")"))
-               TeaUpdateWithErrCheck(t, &m, tea.KeyMsg{Type: tea.KeyEnter})
-               assert.True(t, m.promptModal.LastActionSucceeded(), "open using command substitution should work")
--              assert.Equal(t, xdg.Home, m.getFocusedFilePanel().location)
-+              assert.Equal(t, "/build", m.getFocusedFilePanel().location)
- 
-               m.closeFilePanel()
- 
diff --git a/pkgs/by-name/su/superfile/package.nix b/pkgs/by-name/su/superfile/package.nix
index 2fdc99132d84..06a5044429ff 100644
--- a/pkgs/by-name/su/superfile/package.nix
+++ b/pkgs/by-name/su/superfile/package.nix
@@ -3,6 +3,7 @@
   buildGoModule,
   fetchFromGitHub,
   nix-update-script,
+  writableTmpDirAsHomeHook,
 }:
 let
   version = "1.3.0";
@@ -19,10 +20,6 @@ buildGoModule {
     hash = "sha256-w2YAk5/5FJNet1INHCjr35QqPuCbXRo07za8WkR3hiA=";
   };
 
-  patches = [
-    ./fix-model-prompt-test.patch
-  ];
-
   vendorHash = "sha256-83Vxh9RFYUMOuvtWVAsF2mlcvyU8BlBxZDWQhoj67UU=";
 
   ldflags = [
@@ -30,6 +27,8 @@ buildGoModule {
     "-w"
   ];
 
+  nativeCheckInputs = [ writableTmpDirAsHomeHook ];
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
```
