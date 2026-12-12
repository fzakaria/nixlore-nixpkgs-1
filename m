From: "mihem" <mihem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_0/1]_fetchurl/mirrors:_replace_unreachable_bioconductor.?= =?utf-8?q?jp_with_bioconduct=E2=80=A6?=
Date: Sat, 12 Dec 2026 15:41:43 +0000
Message-ID: <601405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601405
X-GitHub-Login: mihem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


@jbedo

bioconductor.jp  doesn't connect anymore, it is no longer on Bioconductor's official mirror list. . This hangs serveral minutes. Since I build the whole set weekly, this meant hours of delay.
I added bioconductor.org as a fallback.

1. bioconductor.jp doesn't accept connections anymore (you tested it with curl -v --connect-timeout 10 http://bioconductor.jp/packages/)
2. it's no longer on Bioconductor's official mirror list (https://www.bioconductor.org/about/mirrors/)
3. it's last in the list → every fetch missing on the first two mirrors hangs there until the TCP timeout (~2 min per attempt, much longer with retries) before failing
4. for you: hours of extra time when building the whole R set uncached
5. why bioconductor.org: it's the source every mirror copies, it's last so it gets little traffic, and the CRAN list does the same with cran.r-project.org
6. a mention of @jbedo, as the R maintainer

Assisted-by: Claude Code (Claude Opus 5.5)

## Things done

- [X] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [X] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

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
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/601405
base-commit: 4447645af70b868a35625e31a180c787590405df
