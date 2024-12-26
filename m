From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: k2pdfopt: fails with SIGABRT on any pdf - glibc error assertion failed
Date: Thu, 26 Dec 2024 14:27:41 +0000
Message-ID: <368349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368349
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

I have not used this program before, and wanted to try it out.
With all of the .PDFs and options that I tried, it immediately fails.
```
Initializing OCR for 4 threads ..Fatal glibc error: malloc.c:4376 (_int_malloc): assertion failed: (unsigned long) (size) >= (unsigned long) (nb)
fish: Job 1, 'OMP_NUM_THREADS=1 k2pdfopt -mod…' terminated by signal SIGABRT (Abort)
```

## Steps To Reproduce

Steps to reproduce the behavior:

1. get a shell with the program
```
$ nix shell nixpkgs/4633a7c72337ea8fd23a4f2ba3972865e3ec685d#k2pdfopt
```
2. invoke it, for example
```
$ k2pdfopt -mode copy 11424529_15.pdf -o 11424529_15_reader.pdf
```
3. press enter at this screen:
```
k2pdfopt v2.55 (w/MuPDF,DjVuLibre,OCR) (c) 1980, GPLv3, http://willus.com
    Compiled Jan  1 1980 with Gnu C v13.3.0 for Linux on x64.

 a. Autostraighten (-as)                 n. Native PDF output (-n)
 b. Bitmap type (-jpg,-png,-bpc)         o. Output name (-o)
bp. Break pages (-bp,-f2p)              oc. OCR (-ocr,-ocrvis,...)
 c. Color/Negative output (-c, -neg)    om. Output margins (-om)
co. Column detection (-col,-ch,...)      p. Page range (-p)
cs. Contrast/Sharpen (-cmax,-g,-s,-wt)  pd. Padding/Marking (-p[lrbt],-mc)
 d. Device selection (-dev,-h,-w,-dpi)   r. Right-to-left page scans (-r)
ds. Document scale factor (-ds)         rt. Rotate source page (-sr)
 f. Fit to single column (-fc)           s. Special (-de,-evl,-gs)
gt. Gap thresholds (-gt...)             sm. Show marked source (-sm)
 j. Justification (-j)                   u. Usage (command line opts)
 l. Landscape mode (-ls)                 v. Vertical spacing (-vb,-vs)
 m. Margin to ignore (-m)                w. Wrap/Reflow text (-wrap,-ws)
mo. Mode (-mode)                         x. Exit on completion (-x)

Selected options:  -mode copy 11424529_15.pdf -o 11424529_15_reader.pdf

Enter option above (h=help, q=quit): 
```

4. it prints
```
Initializing OCR for 4 threads ..Fatal glibc error: malloc.c:4376 (_int_malloc): assertion failed: (unsigned long) (size) >= (unsigned long) (nb)
fish: Job 1, 'k2pdfopt -mode copy 11424529_15…' terminated by signal SIGABRT (Abort)
```
## Expected behavior

It should do it's thing instead and output a resized PDF.

## Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.63, NixOS, 25.05 (Warbler), 25.05.20241125.4633a7c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - channels(mschwaig): `""`
 - channels(root): `"nixos-22.05pre337103.581d2d6c9cd, nixos-hardware"`
 - nixpkgs: `/nix/store/frfyxcpzsdasdin76x83krbhpgkis8b0-source`

## Notify maintainers

@bosu, @danielfullmer, @PatrickDaG 

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/368349
