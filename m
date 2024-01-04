From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: texlive broken fira font in lualatex (with fontsetup)
Date: Thu, 04 Jan 2024 17:30:20 +0000
Message-ID: <278718.c1877495646@nixpkgs.nixlore.dev>
In-Reply-To: <278718@nixpkgs.nixlore.dev>
References: <278718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/278718#issuecomment-1877495646
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The log that I've posted was from texlive.combined.scheme-full. texliveFull produces different paths, but otherwise same result:
```
# rm -rf ~/.texlive2022
# nix-shell -I nixpkgs=channel:nixpkgs-unstable -p texliveFull --pure --run 'lualatex test.tex' 
This is LuaHBTeX, Version 1.15.0 (TeX Live 2022/nixos.org) 
 restricted system commands enabled.
(./test.tex
LaTeX2e <2022-11-01> patch level 1
 L3 programming layer <2023-02-22>
(/nix/store/las8ff1qk473jy0312flsr7ds7b5qxng-texlive-2022-env-texmfdist/tex/lat
ex/base/article.cls
Document Class: article 2022/07/02 v1.4n Standard LaTeX document class

(/nix/store/las8ff1qk473jy0312flsr7ds7b5qxng-texlive-2022-env-texmfdist/tex/lat
ex/base/size10.clo
luaotfload | db : Font names database not found, generating new one.
luaotfload | db : This can take several minutes; please be patient.))
(/nix/store/las8ff1qk473jy0312flsr7ds7b5qxng-texlive-2022-env-texmfdist/tex/lat
ex/fontsetup/fontsetup.sty
fontsetup: Easy font setup by Antonis Tsolomitis

(/nix/store/las8ff1qk473jy0312flsr7ds7b5qxng-texlive-2022-env-texmfdist/tex/lat
ex/fontspec/fontspec.sty
(/nix/store/las8ff1qk473jy0312flsr7ds7b5qxng-texlive-2022-env-texmfdist/tex/lat
ex/l3packages/xparse/xparse.sty
(/nix/store/las8ff1qk473jy0312flsr7ds7b5qxng-texlive-2022-env-texmfdist/tex/lat
ex/l3kernel/expl3.sty
(/nix/store/las8ff1qk473jy0312flsr7ds7b5qxng-texlive-2022-env-texmfdist/tex/lat
ex/l3backend/l3backend-luatex.def)))
(/nix/store/las8ff1qk473jy0312flsr7ds7b5qxng-texlive-2022-env-texmfdist/tex/lat
ex/fontspec/fontspec-luatex.sty
(/nix/store/las8ff1qk473jy0312flsr7ds7b5qxng-texlive-2022-env-texmfdist/tex/lat
ex/base/fontenc.sty)
(/nix/store/las8ff1qk473jy0312flsr7ds7b5qxng-texlive-2022-env-texmfdist/tex/lat
ex/fontspec/fontspec.cfg)))
(/nix/store/las8ff1qk473jy0312flsr7ds7b5qxng-texlive-2022-env-texmfdist/tex/lat
ex/base/ifthen.sty)
(/nix/store/las8ff1qk473jy0312flsr7ds7b5qxng-texlive-2022-env-texmfdist/tex/gen
eric/iftex/iftex.sty)
(/nix/store/las8ff1qk473jy0312flsr7ds7b5qxng-texlive-2022-env-texmfdist/tex/lat
ex/fontsetup/fspfiraot.sty
(/nix/store/las8ff1qk473jy0312flsr7ds7b5qxng-texlive-2022-env-texmfdist/tex/lat
ex/unicode-math/unicode-math.sty
(/nix/store/las8ff1qk473jy0312flsr7ds7b5qxng-texlive-2022-env-texmfdist/tex/lat
ex/unicode-math/unicode-math-luatex.sty
(/nix/store/las8ff1qk473jy0312flsr7ds7b5qxng-texlive-2022-env-texmfdist/tex/lat
ex/l3packages/l3keys2e/l3keys2e.sty)
(/nix/store/las8ff1qk473jy0312flsr7ds7b5qxng-texlive-2022-env-texmfdist/tex/lat
ex/base/fix-cm.sty
(/nix/store/las8ff1qk473jy0312flsr7ds7b5qxng-texlive-2022-env-texmfdist/tex/lat
ex/base/ts1enc.def))
(/nix/store/las8ff1qk473jy0312flsr7ds7b5qxng-texlive-2022-env-texmfdist/tex/lat
ex/amsmath/amsmath.sty
For additional information on amsmath, use the `?' option.

(/nix/store/las8ff1qk473jy0312flsr7ds7b5qxng-texlive-2022-env-texmfdist/tex/lat
ex/amsmath/amstext.sty
(/nix/store/las8ff1qk473jy0312flsr7ds7b5qxng-texlive-2022-env-texmfdist/tex/lat
ex/amsmath/amsgen.sty))
(/nix/store/las8ff1qk473jy0312flsr7ds7b5qxng-texlive-2022-env-texmfdist/tex/lat
ex/amsmath/amsbsy.sty)
(/nix/store/las8ff1qk473jy0312flsr7ds7b5qxng-texlive-2022-env-texmfdist/tex/lat
ex/amsmath/amsopn.sty))
(/nix/store/las8ff1qk473jy0312flsr7ds7b5qxng-texlive-2022-env-texmfdist/tex/lua
latex/lualatex-math/lualatex-math.sty
(/nix/store/las8ff1qk473jy0312flsr7ds7b5qxng-texlive-2022-env-texmfdist/tex/lat
ex/etoolbox/etoolbox.sty))
(/nix/store/las8ff1qk473jy0312flsr7ds7b5qxng-texlive-2022-env-texmfdist/tex/lat
ex/unicode-math/unicode-math-table.tex)))))
(/nix/store/las8ff1qk473jy0312flsr7ds7b5qxng-texlive-2022-env-texmfdist/tex/lat
ex/lipsum/lipsum.sty
(/nix/store/las8ff1qk473jy0312flsr7ds7b5qxng-texlive-2022-env-texmfdist/tex/lat
ex/lipsum/lipsum.ltd.tex)) (./test.aux)

Package lipsum Warning: Unknown language 'latin'. Hyphenation patterns for
(lipsum)                'english' will be used instead.
(lipsum)                
(lipsum)                With LuaTeX, lipsum requires babel to get proper
(lipsum)                hyphenation (you can use \usepackage[base]{babel}).

[1{/nix/store/g6m9k0m4vr4bvmga9imv49wn552rfl6c-texlive-2022-env/share/texmf-var
/fonts/map/pdftex/updmap/pdftex.map}] [2] (./test.aux))
 484 words of node memory still in use:
   6 hlist, 2 vlist, 2 rule, 2 glue, 4 kern, 1 glyph, 6 attribute, 52 glue_spec
, 6 attribute_list, 1 write nodes
   avail lists: 2:38,3:41,4:14,5:1024,6:11,7:7347,9:118,10:9,11:554
</nix/store/yqk0id5a7c7fqjkgj5npvg8cfyl0paws-texlive-fira-4.3/fonts/opentype/pu
blic/fira/FiraSans-Regular.otf>
Output written on test.pdf (2 pages, 10774 bytes).
Transcript written on test.log.
```
If there is something to be fixed, let's find a reproducer.
