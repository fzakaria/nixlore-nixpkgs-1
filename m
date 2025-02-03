From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Building a crate that contains dangling symlinks fails
Date: Mon, 03 Feb 2025 14:19:58 +0000
Message-ID: <376590.c2631136498@nixpkgs.nixlore.dev>
In-Reply-To: <376590@nixpkgs.nixlore.dev>
References: <376590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/376590#issuecomment-2631136498
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I came up with this patch:

```diff
-        cp -prvL "$tree/" $out
-        chmod u+w $out
+        tempDir=$(mktemp -d)
+        cp -prvd "$tree/" "$tempDir/tree"
+        tree="$tempDir/tree"
+
+        chmod -R u+w "$tree"
+        find "$tree" -xtype l -delete
+        cp -prvL "$tree" $out
```
there might be simplifications, but this works.
it's better since it doesn't modify the fetchgit FOD itself.

We could also just invoke python directly and do `shutil.copy_tree` instead
