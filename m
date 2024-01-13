From: "SohamG" <SohamG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Add "mupdf" as a dependency of the emacs closure for PDF viewing
Date: Sat, 13 Jan 2024 22:39:59 +0000
Message-ID: <280824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/280824
X-GitHub-Login: SohamG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Modern Emacs can open pdf files "natively" by just opening them like any other file. However, this feature requires external pdf tools to be present at run time. 

Currently, opening a PDF on NixOS shows the Unicode/text representation of it which is garbage to human eyes. The `mupdf` package needs to be installed on the system (and in PATH) for emacs to be able to "show" the PDF as expected.

Knowing that this one package is needed to get things to work is a bit arcane and we should include it out of the box for a better end user experience. 

Relevant Emacs Documentation (see footnote): https://www.gnu.org/software/emacs/manual/html_node/emacs/Document-View.html

I dont know if polluting the path with a binary thats not explicitly installed is the "Nix Way" of doing things. Perhaps emacs has a build option or something to specify location of pdf related binaries, I haven't checked.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/280824
