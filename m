From: "transgirllucy" <transgirllucy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python3.12-pysaml2
Date: Thu, 02 Jan 2025 14:32:42 +0000
Message-ID: <370253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370253
X-GitHub-Login: transgirllucy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

Steps to reproduce the behavior:

- NixOS unstable
- The package `python3.12-pysaml2-7.5.0` fails to build, its an dependency of matrix-synapse

## Build log

Build Log
```
building the system configuration...
error: builder for '/nix/store/vy39wnlhy7kn15lw5ccwvi6ijxyqk7z5-python3.12-pysaml2-7.5.0.drv' failed with exit code 1;
       last 25 log lines:
       > tests/test_81_certificates.py: 10 warnings
       >   /nix/store/69rj538lkdyc77m14j17bcqpr52dm0kx-python3.12-pysaml2-7.5.0/lib/python3.12/site-packages/saml2/cert.py:246: DeprecationWarning: CSR support in pyOpenSSL is deprecated. You should use the APIs in cryptography.
       >     req_cert = crypto.load_certificate_request(crypto.FILETYPE_PEM, request_cert_str)
       >
       > tests/test_50_server.py: 4 warnings
       > tests/test_81_certificates.py: 11 warnings
       >   /nix/store/69rj538lkdyc77m14j17bcqpr52dm0kx-python3.12-pysaml2-7.5.0/lib/python3.12/site-packages/saml2/cert.py:281: DeprecationWarning: datetime.datetime.utcnow() is deprecated and scheduled for removal in a future version. Use timezone-aware objects to represent datetimes in UTC: datetime.datetime.now(datetime.UTC).
       >     now = pytz.UTC.localize(datetime.datetime.utcnow())
       >
       > tests/test_92_aes.py: 35 warnings
       >   /nix/store/69rj538lkdyc77m14j17bcqpr52dm0kx-python3.12-pysaml2-7.5.0/lib/python3.12/site-packages/saml2/cryptography/symmetric.py:124: DeprecationWarning: AESCipher type is deprecated. It will be removed in the next version. Use saml2.cryptography.symmetric.Default or saml2.cryptography.symmetric.Fernet instead.
       >     _warn(_deprecation_msg, DeprecationWarning)
       >
       > -- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
       > =========================== short test summary info ============================
       > SKIPPED [1] tests/test_37_entity_categories.py:296: Temporarily disabled
       > SKIPPED [1] tests/test_37_entity_categories.py:325: Temporarily disabled
       > SKIPPED [1] tests/test_37_entity_categories.py:358: Temporarily disabled
       > SKIPPED [1] tests/test_60_sp.py:59: s2repoze dependencies not installed
       > SKIPPED [1] tests/test_60_sp.py:62: s2repoze dependencies not installed
       > FAILED tests/test_50_server.py::TestServer1::test_encrypted_response_6 - saml2.cert.CertificateError: Invalid certificate for encryption!
       > FAILED tests/test_50_server.py::TestServer1NonAsciiAva::test_encrypted_response_6 - saml2.cert.CertificateError: Invalid certificate for encryption!
       > FAILED tests/test_81_certificates.py::TestGenerateCertificates::test_validate_cert_chains - AssertionError: False is not true
       > FAILED tests/test_81_certificates.py::TestGenerateCertificates::test_validate_with_root_cert - AssertionError: False is not true
       > = 4 failed, 772 passed, 5 skipped, 4 deselected, 737 warnings in 193.27s (0:03:13) =
       For full logs, run 'nix log /nix/store/vy39wnlhy7kn15lw5ccwvi6ijxyqk7z5-python3.12-pysaml2-7.5.0.drv'.
error: 1 dependencies of derivation '/nix/store/8qxzz2b334waijfs9b1slpm1583lal1h-matrix-synapse-1.121.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/9fnnjr18qwvmdb9mwnpcg0ijklp1q0dg-matrix-synapse-wrapped-1.121.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/lbyj34ndfxnzlc6iaabxqa7y7vdg84cl-matrix-synapse-register_new_matrix_user.drv' failed to build
error: 1 dependencies of derivation '/nix/store/z9wswymlkrfdbbv04kwxd1zq5dndw9qn-unit-matrix-synapse.service.drv' failed to build
error: 1 dependencies of derivation '/nix/store/ah0004c1515wa72ay2h2z745s9hdjpil-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/szx14n8ag33wn6krj89ia0vddvrkzh8z-nixos-system-nix2twink-25.05.20241229.88195a9.drv' failed to build
```
## Additional context

## Metadata

## Notify maintainers

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/370253
