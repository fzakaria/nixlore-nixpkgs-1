From: "DeeUnderscore" <DeeUnderscore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cldr-annotations: fix hash
Date: Wed, 04 Dec 2024 01:37:10 +0000
Message-ID: <361442.r2477079380@nixpkgs.nixlore.dev>
In-Reply-To: <361442@nixpkgs.nixlore.dev>
References: <361442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361442#pullrequestreview-2477079380
X-GitHub-Login: DeeUnderscore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Ran diffoscope on the sources and the only difference is the current zip includes a `LICENSE` file, while the old one did not.

diffoscope output
## Comparing `/nix/store/r537l6bkspssmhr83s646714nbykc97k-source` & `/nix/store/77k4r53pb3w8snni5gjngv3h93qipf9f-source`

### file list
```diff
@@ -1,2 +1,3 @@
+LICENSE
 README-common.md
 common
```
### stat {}
```diff
@@ -1,7 +1,7 @@
 
-  Size: 44        	Blocks: 0          IO Block: 4096   directory
+  Size: 58        	Blocks: 0          IO Block: 4096   directory
 Device: 0,42	Access: (0555/dr-xr-xr-x)  Uid: (    0/    root)   Gid: (    0/    root)
 
 Modify: 1970-01-01 00:00:01.000000000 +0000
```
Built it against master. Did not built it against staging, but it looks good.

Reviewed-by: DeeUnderscore <DeeUnderscore@users.noreply.github.com>
