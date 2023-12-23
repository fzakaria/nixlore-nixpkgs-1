From: "qubitnano" <qubitnano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Update request: shipwright 7.1.1 -> 8.0.4
Date: Sat, 23 Dec 2023 04:59:48 +0000
Message-ID: <276209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/276209
X-GitHub-Login: qubitnano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Package name: shipwright
- Latest released version: 8.0.4

- Current version on the unstable channel: 7.1.1
- Current version on the stable/release channel: 7.0.2

- [x] Checked the [nixpkgs pull requests](https://github.com/NixOS/nixpkgs/pulls)

**Notify maintainers**
@IvarWithoutBones  @j0lol

-----

I tried updating myself and found 8.0.4 fails building with error
```
[1276/1276] Linking CXX executable soh/soh.elf
/build/source/OTRExporter /build/source/build
Traceback (most recent call last):
  File "/build/source/OTRExporter/./extract_assets.py", line 79, in <module>
    main()
  File "/build/source/OTRExporter/./extract_assets.py", line 75, in main
    BuildOTR(os.path.join(args.xml_root, rom.version.xml_ver), rom.file_path, zapd_exe=args.zapd_exe, genHeaders=args.gen_headers,
             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "<frozen posixpath>", line 76, in join
TypeError: expected str, bytes or os.PathLike object, not NoneType
/nix/store/d4jf1cbbk494zwgbqz31pxgigpsbh6w2-stdenv-linux/setup: line 131: pop_var_context: head of shell_variables not a function context
```
I bisected to upstream commit https://github.com/HarbourMasters/Shipwright/commit/e369ad4c868cbc045d4423ce2c456d7730c5b6a4

and the file https://github.com/harbourmasters/OTRExporter/compare/89de1472606b101a25d489d3e01f1769d3bc186c...f1bc0a726813d7e70ad471fdebd080e6fd77996a#diff-4b4644dbb8e812342c946586700c826ea4234a75e1ac9d2e73af24c84c372cfeR75

 but I'm not sure how to resolve right now.

-----

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/276209
