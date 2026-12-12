From: "mimame" <mimame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] meme-suite: adopt and modernize
Date: Sat, 12 Dec 2026 04:31:41 +0000
Message-ID: <601160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601160
X-GitHub-Login: mimame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212043141.prrwvloeyAsTuIA9drePZrw9NGSac0Sar89-i_eejlg@z>

meme-suite: adopt and modernize

The package was orphaned since 8e77949010dd, I take over maintainership.

Version stays at 5.5.9. Changes to the expression:

- finalAttrs style, mainProgram, changelog, nix-update updateScript
  scraping https://meme-suite.org/meme/doc/release-notes.html
- strictDeps and parallel building
- link against nixpkgs libxml2 and libxslt. MEME only probes for
  xml2-config and xslt-config, which current releases of those
  libraries no longer ship, so the expression passes stub scripts
  through XML2_CONFIG and XSLT_CONFIG. The bundled copy is a libxml2
  2.7.8 fork from 2010
- fix the perl wrapper scripts: xstreme and several libexec helpers
  (xstreme_html_to_tsv, meme-chip, ...) load File::Which,
  HTML::Parser, HTML::Template, HTML::TreeBuilder, JSON and
  XML::Simple at runtime, but the bare perl embedded in their
  shebangs carries none of them, so those binaries abort. The
  package now builds with a perlPackages.perl.withPackages perl
- doCheck = true with inetutils (make check calls hostname). The
  upstream suite passes 192/192 on x86_64-linux and aarch64-darwin
- passthru.tests running mast and fimo against the sample crp motif
  from $out/share, scanning a small FASTA defined in the expression
- platforms: linux -> unix, upstream supports macOS

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.

### AI disclosure

The diff, commit message and this description were drafted with an AI
assistant (OpenCode, model Qwen3.8 Flash). Every build, test run and
documentation audit listed above was executed and checked.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/601160
base-commit: 28d9f73373cb58062f7b43e2b212910b3589568b
