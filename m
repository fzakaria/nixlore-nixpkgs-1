From: "apraga" <apraga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Failing tests for pysam
Date: Sun, 05 Jan 2025 00:03:51 +0000
Message-ID: <371009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371009
X-GitHub-Login: apraga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

3 tests fails to pass (tested with python 3.11 and python 3.12)

## Steps To Reproduce

Steps to reproduce the behavior:

1. ` nix-build -A python311Packages.pysam` from the source tree

## Expected behavior
No errors

## Additional context

Log
```bash
=================================== FAILURES ===================================
_______________________ TestBaseModifications.testChebi ________________________

self = <AlignedSegment_test.TestBaseModifications testMethod=testChebi>

    def testChebi(self):
        """reference bases should always be the same nucleotide
        """
        filename = os.path.join(BAM_DATADIR, "MM-chebi.bam")
        expect = {
            ("C", 0, "m"): [(6, 102), (17, 128), (20, 153), (31, 179), (34, 204)],
            ("N", 0, "n"): [(15, 212)],
            ("C", 0, 76792): [(19, 161), (34, 187)],
        }

        with pysam.AlignmentFile(filename, check_sq=False) as inf:
            r = next(iter(inf))
>           self.assertDictEqual(r.modified_bases, expect)
E           AssertionError: None is not an instance of <class 'dict'> : First argument is not a dictionary

tests/AlignedSegment_test.py:1077: AssertionError
________________________ TestHeaderWriteRead.test_CRAM _________________________

self = <AlignmentFileHeader_test.TestHeaderWriteRead testMethod=test_CRAM>

    def test_CRAM(self):
        header = copy.copy(self.header)
        if "PG" in header:
            # for CRAM, \t needs to be quoted:
            header['PG'][1]['CL'] = re.sub(r"\t", r"\\\\t", header['PG'][1]['CL'])
>       self.check_read_write("wc", header)

tests/AlignmentFileHeader_test.py:320:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
tests/AlignmentFileHeader_test.py:290: in check_read_write
    with pysam.AlignmentFile(
pysam/libcalignmentfile.pyx:1755: in pysam.libcalignmentfile.AlignmentFile.__exit__
    ???
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

>   ???
E   FileNotFoundError: [Errno 2] No such file or directory

pysam/libcalignmentfile.pyx:1687: FileNotFoundError
_______________________ TestHeaderLargeContigs.test_CRAM _______________________

self = <AlignmentFileHeader_test.TestHeaderLargeContigs testMethod=test_CRAM>

    def test_CRAM(self):
        header = copy.copy(self.header)
        if "PG" in header:
            # for CRAM, \t needs to be quoted:
            header['PG'][1]['CL'] = re.sub(r"\t", r"\\\\t", header['PG'][1]['CL'])
>       self.check_read_write("wc", header)

tests/AlignmentFileHeader_test.py:320:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
tests/AlignmentFileHeader_test.py:290: in check_read_write
    with pysam.AlignmentFile(
pysam/libcalignmentfile.pyx:1755: in pysam.libcalignmentfile.AlignmentFile.__exit__
    ???
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

>   ???
E   FileNotFoundError: [Errno 2] No such file or directory

pysam/libcalignmentfile.pyx:1687: FileNotFoundError
=============================== warnings summary ===============================
tests/samtools_test.py::SamtoolsTest::testStatements
tests/samtools_test.py::PysamTest::testStatements
  /build/source/tests/samtools_test.py:133: UserWarning: versions of pysam.samtools and samtools differ: 1.18 != 1.19.2
    warnings.warn(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/AlignedSegment_test.py::TestBaseModifications::testChebi - AssertionError: None is not an instance of <class 'dict'> : First argument ...
FAILED tests/AlignmentFileHeader_test.py::TestHeaderWriteRead::test_CRAM - FileNotFoundError: [Errno 2] No such file or directory
FAILED tests/AlignmentFileHeader_test.py::TestHeaderLargeContigs::test_CRAM - FileNotFoundError: [Errno 2] No such file or directory
============ 3 failed, 942 passed, 13 skipped, 2 warnings in 11.60s ============
error: builder for '/nix/store/6xmc187272yzdpilxz8z6knprxs2bqy9-python3.11-pysam-0.22.1.drv' failed with exit code 1;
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
       > ============ 3 failed, 942 passed, 13 skipped, 2 warnings in 11.60s ============
       For full logs, run 'nix-store -l /nix/store/6xmc187272yzdpilxz8z6knprxs2bqy9-python3.11-pysam-0.22.1.drv'.
```
## Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.67-gentoo-dist, Gentoo, noversion, nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.2`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`

## Notify maintainers

@unode for any idea :)

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/371009
