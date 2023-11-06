From: "fedeinthemix" <fedeinthemix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: TeXLive commands make4ht, tex4ebook fail to process images
Date: Mon, 06 Nov 2023 17:01:05 +0000
Message-ID: <265880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/265880
X-GitHub-Login: fedeinthemix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I'm trying to produce html and epub files from a LaTeX document with the *ht* tools and it looks like they don't work properly.

Given the following simple input, with a PDF file pic.pdf,
```latex
\documentclass[11pt,a4paper,twoside]{article}
\usepackage{graphicx}
\begin{document}

\section{Introduction}

Look at this Figure~\ref{fig:pic}

\begin{figure}
  \centering
  \includegraphics{pic}
  \caption{Pic.}
  \label{fig:pic}
\end{figure}
\end{document}
```
the commands `make4ht`and `tex4ebook` give the following errors
```bash
$ make4ht test.tex "mathjax"
[STATUS]  make4ht: Conversion started
[STATUS]  make4ht: Input file: test.tex
sh: line 1: rungs: command not found
[STATUS]  make4ht: Conversion finished
```
```bash
$ tex4ebook test.tex mathml
[STATUS]  tex4ebook: Conversion started
[STATUS]  tex4ebook: Input file: test.tex
sh: line 1: rungs: command not found
[ERROR]   mkutils: File pic-.png doesn't exist
cp: cannot stat 'pic-.png': No such file or directory
sh: line 1: tidy: command not found
[WARNING] exec_epub: tidy command seems missing, you should install it in order
  to make valid epub file
[STATUS]  tex4ebook: Conversion finished
```
In both cases the output is produced, but the image is missing.

### Notify maintainers

@veprbl @vcunat

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.60, NixOS, 23.05 (Stoat), 23.05.4662.34bdaaf1f0b7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.6`
 - channels(beffa): `""`
 - channels(root): `"nixos-23.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/265880
