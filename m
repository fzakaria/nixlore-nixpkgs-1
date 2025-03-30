From: "3pleX-dev" <3pleX-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unreproducible Package: arandr
Date: Sun, 30 Mar 2025 16:33:35 +0000
Message-ID: <383869.c2764638057@nixpkgs.nixlore.dev>
In-Reply-To: <383869@nixpkgs.nixlore.dev>
References: <383869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/383869#issuecomment-2764638057
X-GitHub-Login: 3pleX-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @TessyJames28, just stumbled upon this and did a quick exploration on the source [here](https://christian.amsuess.com/tools/arandr/files/arandr-0.1.11.tar.gz), you can see that the man page is being generated from this code in `setup.py`. 
```py
if not self.dry_run:
    compressed = gzip.open(gzfile, 'w', 9)
    compressed.write(manpage)
    compressed.close()
```
One way to help make the builds reproducible would be to modify this in a patch e.g `compressed = gzip.open(gzfile, 'w', 9, mtime=0)` so that gzip uses a constant timestamp (0). This way we won't have to do decompression/recompression within the derivation. Hope this helps!
