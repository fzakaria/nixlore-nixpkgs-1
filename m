From: "peterbecich" <peterbecich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [staging-next] Build failure: `python3Packages.beautifulsoup4` on `staging` and `staging-next`
Date: Sat, 31 May 2025 02:33:22 +0000
Message-ID: <412556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/412556
X-GitHub-Login: peterbecich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- `staging`
- `staging-next`

### Steps to reproduce



```
nix build nixpkgs/staging#python3Packages.beautifulsoup4
```
or
```
nix build nixpkgs/staging-next#python3Packages.beautifulsoup4
```




### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

_No response_

### Relevant log output

```console
result:

error: builder for '/nix/store/xwayf8wqkcdxfma8apqhprgih1khk2d5-python3.13-beautifulsoup4-4.13.4.drv' failed with exit code 1;
       last 10 log lines:
       >         # Verify that the documents come out the same.
       > >       assert obj.decode() == self.document_for(compare_parsed_to)
       > E       AssertionError
       >
       > bs4/tests/__init__.py:131: AssertionError
       > =========================== short test summary info ============================
       > FAILED bs4/tests/test_lxml.py::TestLXMLTreeBuilder::test_real_xhtml_document - AssertionError
       > FAILED bs4/tests/test_lxml.py::TestLXMLTreeBuilder::test_processing_instruction - AssertionError
       > FAILED bs4/tests/test_lxml.py::TestLXMLTreeBuilder::test_out_of_range_entity - AssertionError
       > =================== 3 failed, 841 passed, 7 skipped in 3.09s ===================
       For full logs, run 'nix-store -l /nix/store/xwayf8wqkcdxfma8apqhprgih1khk2d5-python3.13-beautifulsoup4-4.13.4.drv'.
```

### Additional context

_No response_

### System metadata

Linux

```
$ nix-shell -p nix-info --run "nix-info -m"               
this path will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/zlgykw2cwbyh9g5axsr11l1qfm3azwsp-nix-info
copying path '/nix/store/zlgykw2cwbyh9g5axsr11l1qfm3azwsp-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.22+bpo-amd64, Debian GNU/Linux, 12 (bookworm), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/cwy7b8lcbfskclw84mk7lc88fc7259nm-nixpkgs/nixpkgs`

```

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/412556
