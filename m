From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fontforge: move to by-name, improve on Darwin and no Python
Date: Mon, 30 Dec 2024 08:12:13 +0000
Message-ID: <367807.c2565152508@nixpkgs.nixlore.dev>
In-Reply-To: <367807@nixpkgs.nixlore.dev>
References: <367807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367807#issuecomment-2565152508
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Dejavu fonts (`dejavu-fonts-full-2.37`, used in `dejavu_fonts`) fail to build on staging on darwin because of fontforge errors, not sure if it's caused by this PR or by #355789.
```
┃        > scripts/generate.pe tmp/DejaVuMathTeXGyre.sfd
┃        > scripts/generate.pe: line 16: def_gen_flags: command not found
┃        > scripts/generate.pe: line 17: exp_gen_flags: command not found
┃        > scripts/generate.pe: line 20: syntax error near unexpected token `"Your version of FontForge is too old - 20080330 or newer is required"'
┃        > scripts/generate.pe: line 20: `  Error("Your version of FontForge is too old - 20080330 or newer is required");'
┃        > make: *** [Makefile:99: build/DejaVuMathTeXGyre.ttf] Fehler 2
```
Edit: patching dejavu fonts to explicitly call fontforge with `-lang=ff` fixes it, but I'm concerned this broke more font packages than just dejavu
```diff
diff --git a/Makefile b/Makefile
index 53f2ab94..18938f31 100644
--- a/Makefile
+++ b/Makefile
@@ -96,7 +96,7 @@ $(BUILDDIR)/DejaVuLGCMathTeXGyre.ttf: $(TMPDIR)/DejaVuLGCMathTeXGyre.sfd
 $(BUILDDIR)/%.ttf: $(TMPDIR)/%.sfd
 	@echo "[3] $< => $@"
 	install -d $(dir $@)
-	$(GENERATE) $<
+	fontforge -lang=ff $(GENERATE) $<
 	mv $<.ttf $@
 	$(TTPOSTPROC) $@
 	$(RM) $@~
```
Edit 2: I can't really make any sense of why this would break after either PR. Fontforge is supposed to detect the scripting language by file extension if none is explicitly defined. Also, running the scripts directly using the exact same patched shebang successfully produces a font file... Question is if this is worth investigating further or if we should just patch the dejavu makefile to explicitly specify the scripting language to use.
