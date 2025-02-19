From: "0xTheFr34k" <0xTheFr34k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: netexec
Date: Wed, 19 Feb 2025 02:03:51 +0000
Message-ID: <383232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/383232
X-GitHub-Login: 0xTheFr34k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

Please select a version.

### Steps to reproduce

i add the netexec to my pkgs list in home-manager and it fails to install but its working with nix shell -p 

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

_No response_

### Relevant log output

```console
these 6 derivations will be built:
  /nix/store/j7gpv006cnp24hs6xy0k6ly4h5922bq3-python3.12-asn1tools-0.167.0.drv
  /nix/store/1g213fzd0x0gzrkdgk27snk2b9wmz00g-python3.12-aardwolf-0.2.11.drv
  /nix/store/5qn7y6msw7igd22vdnzgar397ry51mmp-netexec-1.3.0.drv
  /nix/store/fbim27dgndl11zvri1yaabml69q01dv3-home-manager-path.drv
  /nix/store/1rdgq512qvam7kbzzk42fbs5xq2v7a1x-activation-script.drv
  /nix/store/wl7rc8dnfva30bm77yx1cfyasw2p5ixb-home-manager-generation.drv
building '/nix/store/j7gpv006cnp24hs6xy0k6ly4h5922bq3-python3.12-asn1tools-0.167.0.drv'...
error: builder for '/nix/store/j7gpv006cnp24hs6xy0k6ly4h5922bq3-python3.12-asn1tools-0.167.0.drv' failed with exit code 1;
       last 25 log lines:
       > /nix/store/bgxk9asjlvn495iw8mvyvs050jdg4h7i-python3.12-pyparsing-3.2.1/lib/python3.12/site-packages/pyparsing/core.py:284: in wrapper
       >     ret = func(*args[limit:])
       > _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
       >
       > _s = 'CSource DEFINITIONS AUTOMATIC TAGS ::=\n\nBEGIN\n\nIMPORTS REFERENCED-SEQUENCE, REFERENCED-ENUM, REFERENCED-INT FROM ...             base (2),\n                     exponent (-1074..971)\n                 })\n\nBool ::= BOOLEAN\n\nEND\n\n'
       > _l = 6913
       > tokens = ParseResults(['AB', '::=', 'AA', {'actual-parameters': [{'type': 'R'}, {'type': 'Y'}]}], {})
       >
       >     def convert_parameterized_object_class_assignment(_s, _l, tokens):
       >         members = []
       >
       >         for member in tokens[3]:
       > >           if member[0][1].islower():
       > E           IndexError: string index out of range
       >
       > asn1tools/parser.py:712: IndexError
       > =========================== short test summary info ============================
       > FAILED tests/test_command_line.py::Asn1ToolsCommandLineTest::test_command_line_generate_c_source_uper - SystemExit: error: string index out of range
       > FAILED tests/test_compile.py::Asn1ToolsCompileTest::test_missing_parameterized_value - IndexError: string index out of range
       > FAILED tests/test_codecs_consistency.py::Asn1ToolsCodecsConsistencyTest::test_c_source - IndexError: string index out of range
       > FAILED tests/test_oer.py::Asn1ToolsOerTest::test_c_source - IndexError: string index out of range
       > FAILED tests/test_command_line.py::Asn1ToolsCommandLineTest::test_command_line_generate_rust_source_uper - SystemExit: error: string index out of range
       > FAILED tests/test_parse.py::Asn1ToolsParseTest::test_parse_parameterization - IndexError: string index out of range
       > FAILED tests/test_command_line.py::Asn1ToolsCommandLineTest::test_command_line_generate_c_source_oer - IndexError: string index out of range
       > ======================== 7 failed, 465 passed in 14.23s ========================
       For full logs, run 'nix log /nix/store/j7gpv006cnp24hs6xy0k6ly4h5922bq3-python3.12-asn1tools-0.167.0.drv'.
error: 1 dependencies of derivation '/nix/store/1g213fzd0x0gzrkdgk27snk2b9wmz00g-python3.12-aardwolf-0.2.11.drv' failed to build
error: 1 dependencies of derivation '/nix/store/5qn7y6msw7igd22vdnzgar397ry51mmp-netexec-1.3.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/fbim27dgndl11zvri1yaabml69q01dv3-home-manager-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/wl7rc8dnfva30bm77yx1cfyasw2p5ixb-home-manager-generation.drv' failed to build
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.76, NixOS, 24.11 (Vicuna), 24.11.714363.44534bc021b8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/383232
