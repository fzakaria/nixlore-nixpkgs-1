From: "gleachkr" <gleachkr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python311Packages.cfn-lint
Date: Mon, 03 Mar 2025 22:43:34 +0000
Message-ID: <386855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/386855
X-GitHub-Login: gleachkr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

nix build nixpkgs#python311Packages.cfn-lint

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

500 Server Error on https://hydra.nixos.org/search?query=python311Packages.moto

### Relevant log output
```console
error: builder for '/nix/store/348pl00gkh3l8yascn9m5xkyqw9v1hkc-python3.11-cfn-lint-1.22.5.drv' failed with exit code 1;
       last 25 log lines:
       > self = <test.integration.test_quickstart_templates_non_strict.TestQuickStartTemplates testMethod=test_templates>
       >
       >     def test_templates(self):
       >         """Test Successful JSON Parsing"""
       >         self.maxDiff = None
       > >       self.run_scenarios(
       >             [
       >                 "--include-checks",
       >                 "I",
       >                 "--include-experimental",
       >                 "--configure-rule",
       >                 "E3012:strict=false",
       >             ]
       >         )
       >
       > test/integration/test_quickstart_templates_non_strict.py:48:
       > _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
       > test/integration/__init__.py:72: in run_scenarios
       >     self.assertEqual(
       > E   AssertionError: 14 != 12 : Expected 12 exit code, got 14 on test/fixtures/templates/quickstart/openshift.yaml
       > =========================== short test summary info ============================
       > FAILED test/integration/test_quickstart_templates.py::TestQuickStartTemplates::test_templates - AssertionError: Lists differ: [{'Fi[7959 chars]d': 'a558f797-c06f-58d4-92f3...
       > FAILED test/integration/test_quickstart_templates_non_strict.py::TestQuickStartTemplates::test_module_integration - AssertionError: expected call not found.
       > FAILED test/integration/test_quickstart_templates_non_strict.py::TestQuickStartTemplates::test_templates - AssertionError: 14 != 12 : Expected 12 exit code, got 14 on test/fixtures/t...
       > =========== 3 failed, 1731 passed, 9 deselected in 66.71s (0:01:06) ============
```
### Additional context

Looks a bit like https://github.com/aws-cloudformation/cfn-lint/issues/1705

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.9-arch1-1, Arch Linux, noversion, rolling`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.26.2`
 - nixpkgs: `/nix/store/k5pcd8vlhhqxrahbjsl77j93cb4l1ikz-nixpkgs/nixpkgs`

### Notify maintainers

package is unmaintained.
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
GitHub: https://github.com/NixOS/nixpkgs/issues/386855
