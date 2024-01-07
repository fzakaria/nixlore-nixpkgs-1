From: "MathiasSven" <MathiasSven@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cling possibly using outdated libraries
Date: Sun, 07 Jan 2024 18:21:44 +0000
Message-ID: <279428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/279428
X-GitHub-Login: MathiasSven
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
It seems when trying to run cling with C++20 std some libraries are incorrect, for example, including `iostream` gives out this error:
```
In file included from input_line_3:1:
In file included from /nix/store/qfqjymymsd2x29yknsgllfiq1h64s3f4-gcc-12.3.0/include/c++/12.3.0/iostream:39:
In file included from /nix/store/qfqjymymsd2x29yknsgllfiq1h64s3f4-gcc-12.3.0/include/c++/12.3.0/ostream:38:
In file included from /nix/store/qfqjymymsd2x29yknsgllfiq1h64s3f4-gcc-12.3.0/include/c++/12.3.0/ios:42:
In file included from /nix/store/qfqjymymsd2x29yknsgllfiq1h64s3f4-gcc-12.3.0/include/c++/12.3.0/bits/ios_base.h:41:
In file included from /nix/store/qfqjymymsd2x29yknsgllfiq1h64s3f4-gcc-12.3.0/include/c++/12.3.0/bits/locale_classes.h:40:
In file included from /nix/store/qfqjymymsd2x29yknsgllfiq1h64s3f4-gcc-12.3.0/include/c++/12.3.0/string:53:
In file included from /nix/store/qfqjymymsd2x29yknsgllfiq1h64s3f4-gcc-12.3.0/include/c++/12.3.0/bits/basic_string.h:39:
In file included from /nix/store/qfqjymymsd2x29yknsgllfiq1h64s3f4-gcc-12.3.0/include/c++/12.3.0/ext/alloc_traits.h:34:
/nix/store/qfqjymymsd2x29yknsgllfiq1h64s3f4-gcc-12.3.0/include/c++/12.3.0/bits/alloc_traits.h:263:4: error: no member named 'construct_at' in namespace 'std'; did you mean 'construct'?
          std::construct_at(__p, std::forward<_Args>(__args)...);
          ^~~~~
/nix/store/qfqjymymsd2x29yknsgllfiq1h64s3f4-gcc-12.3.0/include/c++/12.3.0/bits/alloc_traits.h:360:2: note: 'construct' declared here
        construct(_Alloc& __a, _Tp* __p, _Args&&... __args)
        ^
/nix/store/qfqjymymsd2x29yknsgllfiq1h64s3f4-gcc-12.3.0/include/c++/12.3.0/bits/alloc_traits.h:518:4: error: no member named 'construct_at' in namespace 'std'; did you mean 'construct'?
          std::construct_at(__p, std::forward<_Args>(__args)...);
          ^~~~~
/nix/store/qfqjymymsd2x29yknsgllfiq1h64s3f4-gcc-12.3.0/include/c++/12.3.0/bits/alloc_traits.h:511:2: note: 'construct' declared here
        construct(allocator_type& __a __attribute__((__unused__)), _Up* __p,
```
### Steps To Reproduce
`nix-shell -p cling --run "cling -std=gnu++2a '#include <iostream>'"`
or
`nix-shell -p cling --run "cling -std=c++2a '#include <iostream>'"`

### Notify maintainers

@thomasjm

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.6, NixOS, 24.05 (Uakari), 24.05.20231211.a9bf124`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `""`
 - channels(mathiassven): `"home-manager"`
 - nixpkgs: `/nix/store/4fgs7yzsy2dqnjw8j42qlp9i1vgarzy0-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/279428
