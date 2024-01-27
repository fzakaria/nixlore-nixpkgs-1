From: "jtbx" <jtbx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dopewars: init at 1.6.2
Date: Sat, 27 Jan 2024 01:55:40 +0000
Message-ID: <281805.c1912910404@nixpkgs.nixlore.dev>
In-Reply-To: <281805@nixpkgs.nixlore.dev>
References: <281805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281805#issuecomment-1912910404
X-GitHub-Login: jtbx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please create a new file named chmod755.diff in the same directory as package.nix with these contents:
```diff
diff --git a/src/Makefile.am b/src/Makefile.am
index 4b0c466..ce008fa 100644
--- a/src/Makefile.am
+++ b/src/Makefile.am
@@ -54,7 +54,7 @@ install-exec-hook:
 	@chgrp games ${DOPEBIN} || chgrp wheel ${DOPEBIN} || \
 	  ( echo "WARNING: Cannot change group of dopewars binary - the high"; \
 	    echo "score file may be unreadable or unwriteable by some users" )
-	chmod 2755 ${DOPEBIN}
+	chmod 755 ${DOPEBIN}
 
 install-data-local:
 	${mkinstalldirs} ${PIXDIR}


```

Remove `patchPhase` and replace it with this line:
```nix
  patches = [ ./chmod755.diff ];
```
