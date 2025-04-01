From: "TessyJames28" <TessyJames28@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unreproducible Package: arandr
Date: Tue, 01 Apr 2025 14:21:49 +0000
Message-ID: <383869.c2769553010@nixpkgs.nixlore.dev>
In-Reply-To: <383869@nixpkgs.nixlore.dev>
References: <383869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/383869#issuecomment-2769553010
X-GitHub-Login: TessyJames28
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After several research and modification of the patch. I finally added the patch to the setup.py that set to mtime=0. However, the timestamp still shows different time for original and modified file. I am trying to understand where the issue is coming from.

original setup.py
```
if not self.dry_run:
                    compressed = gzip.open(gzfile, 'w', 9)
                    compressed.write(manpage)
                    compressed.close()
```

Current one on nixpkgs after applying the patch

```
if not self.dry_run:
                    with open(gzfile, 'wb') as file:
                        with gzip.GzipFile(fileobj=file, mode='wb', filename='', mtime=0, compresslevel=9) as compressed:
                            compressed.write(manpage)
                            compressed.close()
                            file.close()
```

But the timestamp issue is still present in the manpage:

```
│ │ │ ├── +++ /nix/store/6ynbbiqv85ajw0902j8f5pac1i5aqylv-arandr-0.1.11.check/share/man/man1/arandr.1.gz
│ │ │ │ ├── filetype from file(1)
│ │ │ │ │ @@ -1 +1 @@
│ │ │ │ │ +gzip compressed data, was "arandr.1", last modified: Tue Apr  1 13:56:24 2025, max compression
│ │ │ │ │ -gzip compressed data, was "arandr.1", last modified: Wed Mar 19 12:48:04 2025, max compression
│ │ │ │   --- /nix/store/6ynbbiqv85ajw0902j8f5pac1i5aqylv-arandr-0.1.11/share/man/man1/unxrandr.1.gz
│ │ │ ├── +++ /nix/store/6ynbbiqv85ajw0902j8f5pac1i5aqylv-arandr-0.1.11.check/share/man/man1/unxrandr.1.gz
│ │ │ │ ├── filetype from file(1)
│ │ │ │ │ @@ -1 +1 @@
│ │ │ │ │ +gzip compressed data, was "unxrandr.1", last modified: Tue Apr  1 13:56:24 2025, max compression
│ │ │ │ │ -gzip compressed data, was "unxrandr.1", last modified: Wed Mar 19 12:48:04 2025, max compression
```
