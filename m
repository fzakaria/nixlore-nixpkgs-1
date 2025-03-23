From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] globalplatform: init at 2.4.0-unstable-2025-03-23
Date: Sun, 23 Mar 2025 18:13:42 +0000
Message-ID: <392260.r2708678206@nixpkgs.nixlore.dev>
In-Reply-To: <392260@nixpkgs.nixlore.dev>
References: <392260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392260#pullrequestreview-2708678206
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, another gpshell user :-) 

I have a local expression that I didn't upstream yet. Here's the notable differences against mine:

* Version 2.4.0 can be used directly if adding this little snippet:
```
+  # Fails on out-of-source builds. Proposed fix here:                                                                                                                                                                                                                                                                                                                                                                                                                                        
+  # https://github.com/kaoh/globalplatform/pull/96                                                                                                                                                                                                                                                                                                                                                                                                                                           
+  dontUseCmakeBuildDir = true;                                                                                                                                                                                                                                                                                                                                                                                                                                                               
+                                                                                                                                                                                                                                                                                                                                                                                                                                                                                             
+  postPatch = ''                                                                                                                                                                                                                                                                                                                                                                                                                                                                             
+    # Fix incorrect version number.                                                                                                                                                                                                                                                                                                                                                                                                                                                          
+    substituteInPlace gpshell/src/gpshell.1.md \                                                                                                                                                                                                                                                                                                                                                                                                                                             
+        --replace-fail "2.2.0" "${finalAttrs.version}"                                                                                                                                                                                                                                                                                                                                                                                                                                       
+  '';                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        
```

And I ended up with this license:
```
+    # https://github.com/kaoh/globalplatform/issues/81 ("Clarify license for GPShell")                                                                                                                                                                                                                                                                                                                                                                                                       
+    license = lib.licenses.gpl3Plus;                                                                                                                                                                                                                                                                                                                                                                                                                                                         
```
