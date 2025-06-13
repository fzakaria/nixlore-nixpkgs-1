From: "tko" <tko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: sdrangel
Date: Fri, 13 Jun 2025 20:16:28 +0000
Message-ID: <416537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/416537
X-GitHub-Login: tko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Steps to reproduce

`nix run nixpkgs#sdrangel` or add to home-manager

### Can Hydra reproduce this build failure?

Hydra is currently rebuilding this package.

### Link to Hydra build job

_No response_

### Relevant log output
```console
Undefined symbols for architecture arm64:
  "_FLAC__format_blocksize_is_subset", referenced from:
      RemoteTCPSinkSink::applySettings(RemoteTCPSinkSettings const&, QList<QString> const&, bool, bool) in remotetcpsinksink.cpp.o
  "_FLAC__stream_encoder_delete", referenced from:
      RemoteTCPSinkSink::applySettings(RemoteTCPSinkSettings const&, QList<QString> const&, bool, bool) in remotetcpsinksink.cpp.o
  "_FLAC__stream_encoder_finish", referenced from:
      RemoteTCPSinkSink::applySettings(RemoteTCPSinkSettings const&, QList<QString> const&, bool, bool) in remotetcpsinksink.cpp.o
  "_FLAC__stream_encoder_init_stream", referenced from:
      RemoteTCPSinkSink::applySettings(RemoteTCPSinkSettings const&, QList<QString> const&, bool, bool) in remotetcpsinksink.cpp.o
  "_FLAC__stream_encoder_new", referenced from:
      RemoteTCPSinkSink::applySettings(RemoteTCPSinkSettings const&, QList<QString> const&, bool, bool) in remotetcpsinksink.cpp.o
  "_FLAC__stream_encoder_process_interleaved", referenced from:
      RemoteTCPSinkSink::processOneSample(std::__1::complex<float>&) in remotetcpsinksink.cpp.o
  "_FLAC__stream_encoder_set_bits_per_sample", referenced from:
      RemoteTCPSinkSink::applySettings(RemoteTCPSinkSettings const&, QList<QString> const&, bool, bool) in remotetcpsinksink.cpp.o
  "_FLAC__stream_encoder_set_blocksize", referenced from:
      RemoteTCPSinkSink::applySettings(RemoteTCPSinkSettings const&, QList<QString> const&, bool, bool) in remotetcpsinksink.cpp.o
  "_FLAC__stream_encoder_set_channels", referenced from:
      RemoteTCPSinkSink::applySettings(RemoteTCPSinkSettings const&, QList<QString> const&, bool, bool) in remotetcpsinksink.cpp.o
  "_FLAC__stream_encoder_set_compression_level", referenced from:
      RemoteTCPSinkSink::applySettings(RemoteTCPSinkSettings const&, QList<QString> const&, bool, bool) in remotetcpsinksink.cpp.o
  "_FLAC__stream_encoder_set_sample_rate", referenced from:
      RemoteTCPSinkSink::applySettings(RemoteTCPSinkSettings const&, QList<QString> const&, bool, bool) in remotetcpsinksink.cpp.o
  "_FLAC__stream_encoder_set_total_samples_estimate", referenced from:
      RemoteTCPSinkSink::applySettings(RemoteTCPSinkSettings const&, QList<QString> const&, bool, bool) in remotetcpsinksink.cpp.o
  "_FLAC__stream_encoder_set_verify", referenced from:
      RemoteTCPSinkSink::applySettings(RemoteTCPSinkSettings const&, QList<QString> const&, bool, bool) in remotetcpsinksink.cpp.o
ld: symbol(s) not found for architecture arm64
clang++: error: linker command failed with exit code 1 (use -v to see invocation)

:cough: Field can not be longer than 65536 characters
```
### Additional context

Not a new failure. It's been happening with 24.11 all the time; the one from `nixpkgs-24.05-darwin` is the last one I can install successfully.

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 23.6.0, macOS 14.7.6`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `"nixpkgs-25.05-darwin"`
 - nixpkgs: `/nix/store/44im6g6avj288m5wqbnkajhycqbi36f6-nixpkgs-25.05-darwin/nixpkgs`

### Notify maintainers

@alkeryn @Tungsten842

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
GitHub: https://github.com/NixOS/nixpkgs/issues/416537
