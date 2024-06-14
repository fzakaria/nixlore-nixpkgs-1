From: "hxtmdev" <hxtmdev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xpra: 4.4.6 -> 5.0.9
Date: Fri, 14 Jun 2024 10:23:10 +0000
Message-ID: <303930.c2167722947@nixpkgs.nixlore.dev>
In-Reply-To: <303930@nixpkgs.nixlore.dev>
References: <303930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303930#issuecomment-2167722947
X-GitHub-Login: hxtmdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the tarballs are gone, probably as part of https://github.com/Xpra-org/xpra/issues/2967

@aqrln can you add 
[0001-Replace-xpra-src-with-GitHub.zip (GitHub did not allow `.patch`)](https://github.com/user-attachments/files/15836663/0001-Replace-xpra-src-with-GitHub.zip)
```patch
-  src = fetchurl {
-    url = "https://xpra.org/src/${pname}-${version}.tar.xz";
-    hash = "sha256-np9g8F5PN4eB3VpuxMu/rtC2dJ+zXDhs9g9n/sy2iVY=";
+  src = fetchFromGitHub {
+    owner = "Xpra-org";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-geGgQUlUUT/kJ+0KxpHjcHyxOeZmgzka4MTew9kzsCk=";
```
to your branch or would you prefer a new PR?

I successfully tested xpra start with a Firefox window to x86_64-linux NixOS.

This PR adds some type hints in the patches where there were none before (and only for some parameters) but otherwise LGTM 👍🏻
