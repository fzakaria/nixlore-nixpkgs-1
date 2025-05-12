From: "ryand56" <ryand56@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: ceph
Date: Mon, 12 May 2025 00:21:32 +0000
Message-ID: <406306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/406306
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

- Build *ceph*

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/296952995

### Relevant log output
```console
/build/ceph-19.2.2/src/s3select/include/s3select_parquet_intrf.h: In member function 'virtual std::unique_ptr<parquet::PageReader> parquet::ceph::SerializedRowGroup::GetColumnPageReader(int)':
/build/ceph-19.2.2/src/s3select/include/s3select_parquet_intrf.h:995:50: error: could not convert 'meta_decryptor' from 'std::shared_ptr<parquet::Decryptor>' to 'std::function<std::unique_ptr<parquet::Decryptor>()>'
  995 |                         static_cast<int16_t>(i), meta_decryptor, data_decryptor);
      |                                                  ^~~~~~~~~~~~~~
      |                                                  |
      |                                                  std::shared_ptr<parquet::Decryptor>
/build/ceph-19.2.2/src/s3select/include/s3select_parquet_intrf.h:1013:48: error: could not convert 'meta_decryptor' from 'std::shared_ptr<parquet::Decryptor>' to 'std::function<std::unique_ptr<parquet::Decryptor>()>'
 1013 |                       static_cast<int16_t>(i), meta_decryptor, data_decryptor);
      |                                                ^~~~~~~~~~~~~~
      |                                                |
      |                                                std::shared_ptr<parquet::Decryptor>
```
```console
error: builder for '/nix/store/bc8b5vik9l7ajkph1m85x5wnrcnyqc1n-ceph-19.2.2.drv' failed with exit code 2;
       last 25 log lines:
       > /build/ceph-19.2.2/src/log/Entry.h:35:12: warning: 'char* __builtin_strncpy(char*, const char*, long unsigned int)' specified bound 16 equals destination size []
       > In file included from /build/ceph-19.2.2/src/log/Log.h:19,
       >                  from /build/ceph-19.2.2/src/common/dout.h:33:
       > /build/ceph-19.2.2/src/log/Entry.h: In member function 'void librbd::crypto::luks::LoadRequest<I>::finish(int) [with I = librbd::ImageCtx]':
       > /build/ceph-19.2.2/src/log/Entry.h:35:12: warning: 'char* __builtin_strncpy(char*, const char*, long unsigned int)' specified bound 16 equals destination size []
       >    35 |     strncpy(m_thread_name, Thread::get_thread_name().data(), 16);
       >       |            ^
       > /build/ceph-19.2.2/src/log/Entry.h: In member function 'bool librbd::crypto::luks::LoadRequest<I>::handle_read(int) [with I = librbd::ImageCtx]':
       > /build/ceph-19.2.2/src/log/Entry.h:35:12: warning: 'char* __builtin_strncpy(char*, const char*, long unsigned int)' specified bound 16 equals destination size []
       > /build/ceph-19.2.2/src/log/Entry.h:35:12: warning: 'char* __builtin_strncpy(char*, const char*, long unsigned int)' specified bound 16 equals destination size []
       > /build/ceph-19.2.2/src/log/Entry.h:35:12: warning: 'char* __builtin_strncpy(char*, const char*, long unsigned int)' specified bound 16 equals destination size []
       > /build/ceph-19.2.2/src/log/Entry.h: In member function 'void librbd::crypto::luks::LoadRequest<I>::handle_read_header(int) [with I = librbd::ImageCtx]':
       > /build/ceph-19.2.2/src/log/Entry.h:35:12: warning: 'char* __builtin_strncpy(char*, const char*, long unsigned int)' specified bound 16 equals destination size []
       > /build/ceph-19.2.2/src/log/Entry.h:35:12: warning: 'char* __builtin_strncpy(char*, const char*, long unsigned int)' specified bound 16 equals destination size []
       > /build/ceph-19.2.2/src/log/Entry.h:35:12: warning: 'char* __builtin_strncpy(char*, const char*, long unsigned int)' specified bound 16 equals destination size []
       > /build/ceph-19.2.2/src/log/Entry.h:35:12: warning: 'char* __builtin_strncpy(char*, const char*, long unsigned int)' specified bound 16 equals destination size []
       > /build/ceph-19.2.2/src/log/Entry.h:35:12: warning: 'char* __builtin_strncpy(char*, const char*, long unsigned int)' specified bound 16 equals destination size []
       > /build/ceph-19.2.2/src/log/Entry.h:35:12: warning: 'char* __builtin_strncpy(char*, const char*, long unsigned int)' specified bound 16 equals destination size []
       > /build/ceph-19.2.2/src/log/Entry.h: In member function 'void librbd::crypto::luks::LoadRequest<I>::handle_read_keyslots(int) [with I = librbd::ImageCtx]':
       > /build/ceph-19.2.2/src/log/Entry.h:35:12: warning: 'char* __builtin_strncpy(char*, const char*, long unsigned int)' specified bound 16 equals destination size []
       > /build/ceph-19.2.2/src/log/Entry.h: In member function 'void librbd::util::detail::C_CallbackAdapter<T, MF>::finish(int) [with T = librbd::crypto::luks::LoadRequest<librbd::ImageCtx>; void (T::* MF)(int) = &librbd::crypto::luks::LoadRequest<librbd::ImageCtx>::handle_read_keyslots]':
       > /build/ceph-19.2.2/src/log/Entry.h:35:12: warning: 'char* __builtin_strncpy(char*, const char*, long unsigned int)' specified bound 16 equals destination size []
       > [ 84%] Linking CXX static library ../../lib/librbd_internal.a
       > [ 84%] Built target rbd_internal
       > make: *** [Makefile:146: all] Error 2
       For full logs, run 'nix log /nix/store/bc8b5vik9l7ajkph1m85x5wnrcnyqc1n-ceph-19.2.2.drv'.
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.13.12-xanmod1, NixOS, 24.11 (Vicuna), 24.11.20250506.1d3aeb5`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.14`
 - nixpkgs: `/nix/store/lzml2qh553njgdalw5cbbc208vwachr6-source`

### Notify maintainers

@adevress
@alexanderkjeldaas
@johanot
@krav
@nh2
@benaryorg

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
GitHub: https://github.com/NixOS/nixpkgs/issues/406306
