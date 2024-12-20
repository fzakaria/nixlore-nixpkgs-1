From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] python312Packages.pysam: 0.22.1 -> 0.22.1-unstable-2024-10-30
Date: Fri, 20 Dec 2024 19:35:09 +0000
Message-ID: <366911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366911
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fix test failures
```
python3.12-pysam> =================================== FAILURES ===================================
python3.12-pysam> _______________________ TestBaseModifications.testChebi ________________________
python3.12-pysam> self = <AlignedSegment_test.TestBaseModifications testMethod=testChebi>
python3.12-pysam>     def testChebi(self):
python3.12-pysam>         """reference bases should always be the same nucleotide
python3.12-pysam>         """
python3.12-pysam>         filename = os.path.join(BAM_DATADIR, "MM-chebi.bam")
python3.12-pysam>         expect = {
python3.12-pysam>             ("C", 0, "m"): [(6, 102), (17, 128), (20, 153), (31, 179), (34, 204)],
python3.12-pysam>             ("N", 0, "n"): [(15, 212)],
python3.12-pysam>             ("C", 0, 76792): [(19, 161), (34, 187)],
python3.12-pysam>         }
python3.12-pysam>         with pysam.AlignmentFile(filename, check_sq=False) as inf:
python3.12-pysam>             r = next(iter(inf))
python3.12-pysam> >           self.assertDictEqual(r.modified_bases, expect)
python3.12-pysam> E           AssertionError: None is not an instance of <class 'dict'> : First argument is not a dictionary
python3.12-pysam> tests/AlignedSegment_test.py:1077: AssertionError
python3.12-pysam> ________________________ TestHeaderWriteRead.test_CRAM _________________________
python3.12-pysam> self = <AlignmentFileHeader_test.TestHeaderWriteRead testMethod=test_CRAM>
python3.12-pysam>     def test_CRAM(self):
python3.12-pysam>         header = copy.copy(self.header)
python3.12-pysam>         if "PG" in header:
python3.12-pysam>             # for CRAM, \t needs to be quoted:
python3.12-pysam>             header['PG'][1]['CL'] = re.sub(r"\t", r"\\\\t", header['PG'][1]['CL'])
python3.12-pysam> >       self.check_read_write("wc", header)
python3.12-pysam> tests/AlignmentFileHeader_test.py:320:
python3.12-pysam> _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
python3.12-pysam> tests/AlignmentFileHeader_test.py:290: in check_read_write
python3.12-pysam>     with pysam.AlignmentFile(
python3.12-pysam> pysam/libcalignmentfile.pyx:1755: in pysam.libcalignmentfile.AlignmentFile.__exit__
python3.12-pysam>     ???
python3.12-pysam> _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
python3.12-pysam> >   ???
python3.12-pysam> E   FileNotFoundError: [Errno 2] No such file or directory
python3.12-pysam> pysam/libcalignmentfile.pyx:1687: FileNotFoundError
python3.12-pysam> _______________________ TestHeaderLargeContigs.test_CRAM _______________________
python3.12-pysam> self = <AlignmentFileHeader_test.TestHeaderLargeContigs testMethod=test_CRAM>
python3.12-pysam>     def test_CRAM(self):
python3.12-pysam>         header = copy.copy(self.header)
python3.12-pysam>         if "PG" in header:
python3.12-pysam>             # for CRAM, \t needs to be quoted:
python3.12-pysam>             header['PG'][1]['CL'] = re.sub(r"\t", r"\\\\t", header['PG'][1]['CL'])
python3.12-pysam> >       self.check_read_write("wc", header)
python3.12-pysam> tests/AlignmentFileHeader_test.py:320:
python3.12-pysam> _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
python3.12-pysam> tests/AlignmentFileHeader_test.py:290: in check_read_write
python3.12-pysam>     with pysam.AlignmentFile(
python3.12-pysam> pysam/libcalignmentfile.pyx:1755: in pysam.libcalignmentfile.AlignmentFile.__exit__
python3.12-pysam>     ???
python3.12-pysam> _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
python3.12-pysam> >   ???
python3.12-pysam> E   FileNotFoundError: [Errno 2] No such file or directory
python3.12-pysam> pysam/libcalignmentfile.pyx:1687: FileNotFoundError
python3.12-pysam> =============================== warnings summary ===============================
python3.12-pysam> tests/samtools_test.py::SamtoolsTest::testStatements
python3.12-pysam> tests/samtools_test.py::PysamTest::testStatements
python3.12-pysam>   /build/source/tests/samtools_test.py:133: UserWarning: versions of pysam.samtools and samtools differ: 1.18 != 1.19.2
python3.12-pysam>     warnings.warn(
python3.12-pysam> -- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
python3.12-pysam> =========================== short test summary info ============================
python3.12-pysam> FAILED tests/AlignedSegment_test.py::TestBaseModifications::testChebi - AssertionError: None is not an instance of <class 'dict'> : First argument ...
python3.12-pysam> FAILED tests/AlignmentFileHeader_test.py::TestHeaderWriteRead::test_CRAM - FileNotFoundError: [Errno 2] No such file or directory
python3.12-pysam> FAILED tests/AlignmentFileHeader_test.py::TestHeaderLargeContigs::test_CRAM - FileNotFoundError: [Errno 2] No such file or directory
python3.12-pysam> ============ 3 failed, 942 passed, 13 skipped, 2 warnings in 20.28s ============
error: builder for '/nix/store/7b6qdi200lqwhsmycd205c29a2pzbvrw-python3.12-pysam-0.22.1.drv' failed with exit code 1;
       last 25 log lines:
       >
       > tests/AlignmentFileHeader_test.py:320:
       > _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
       > tests/AlignmentFileHeader_test.py:290: in check_read_write
       >     with pysam.AlignmentFile(
       > pysam/libcalignmentfile.pyx:1755: in pysam.libcalignmentfile.AlignmentFile.__exit__
       >     ???
       > _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
       >
       > >   ???
       > E   FileNotFoundError: [Errno 2] No such file or directory
       >
       > pysam/libcalignmentfile.pyx:1687: FileNotFoundError
       > =============================== warnings summary ===============================
       > tests/samtools_test.py::SamtoolsTest::testStatements
       > tests/samtools_test.py::PysamTest::testStatements
       >   /build/source/tests/samtools_test.py:133: UserWarning: versions of pysam.samtools and samtools differ: 1.18 != 1.19.2
       >     warnings.warn(
       >
       > -- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
       > =========================== short test summary info ============================
       > FAILED tests/AlignedSegment_test.py::TestBaseModifications::testChebi - AssertionError: None is not an instance of <class 'dict'> : First argument ...
       > FAILED tests/AlignmentFileHeader_test.py::TestHeaderWriteRead::test_CRAM - FileNotFoundError: [Errno 2] No such file or directory
       > FAILED tests/AlignmentFileHeader_test.py::TestHeaderLargeContigs::test_CRAM - FileNotFoundError: [Errno 2] No such file or directory
       > ============ 3 failed, 942 passed, 13 skipped, 2 warnings in 20.28s ============
       For full logs, run 'nix log /nix/store/7b6qdi200lqwhsmycd205c29a2pzbvrw-python3.12-pysam-0.22.1.drv'.
```
## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#linking-nixos-module-tests-to-a-package) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [25.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/366911
base-commit: 449a025bc68f71f90ac60196980886f80642a849
