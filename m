From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: qmmp
Date: Sat, 19 Apr 2025 09:54:59 +0000
Message-ID: <400026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/400026
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

`nix build #qmmp`

### Can Hydra reproduce this build failure?

Hydra is currently rebuilding this package.

### Link to Hydra build job

_No response_

### Relevant log output
```console
 nix build .#qmmp
error: builder for '/nix/store/kzflshmxa9jzfhz1psi3jf8n8mgigviw-qmmp-2.1.8.drv' failed with exit code 2;
       last 25 log lines:
       > /nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/include/QtCore/qttypetraits.h:40:45: note: declared here
       >    40 | constexpr typename std::add_const<T>::type &qAsConst(T &t) noexcept { return t; }
       >       |                                             ^~~~~~~~
       > /build/qmmp-2.1.8/src/qmmpui/playlisttask.cpp:436:43: warning: 'constexpr typename std::add_const<_Tp>::type& qAsConst(T&) [with T = QList<TrackField*>; typename std::add_const<_Tp>::type = const QList<TrackField*>]' is deprecated: Use std::as_const() instead. []
       >   436 |         for(const TrackField *t : qAsConst(m_fields))
       >       |                                   ~~~~~~~~^~~~~~~~~~
       > /nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/include/QtCore/qttypetraits.h:40:45: note: declared here
       >    40 | constexpr typename std::add_const<T>::type &qAsConst(T &t) noexcept { return t; }
       >       |                                             ^~~~~~~~
       > /build/qmmp-2.1.8/src/qmmpui/playlisttask.cpp:456:42: warning: 'constexpr typename std::add_const<_Tp>::type& qAsConst(T&) [with T = QList<QFileInfo>; typename std::add_const<_Tp>::type = const QList<QFileInfo>]' is deprecated: Use std::as_const() instead. []
       >   456 |         for(const QFileInfo &i : qAsConst(l))
       >       |                                  ~~~~~~~~^~~
       > /nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/include/QtCore/qttypetraits.h:40:45: note: declared here
       >    40 | constexpr typename std::add_const<T>::type &qAsConst(T &t) noexcept { return t; }
       >       |                                             ^~~~~~~~
       > /build/qmmp-2.1.8/src/qmmpui/playlisttask.cpp: In member function 'QList<PlayListTrack*> PlayListTask::takeResults(PlayListTrack**)':
       > /build/qmmp-2.1.8/src/qmmpui/playlisttask.cpp:503:43: warning: 'constexpr typename std::add_const<_Tp>::type& qAsConst(T&) [with T = QList<TrackField*>; typename std::add_const<_Tp>::type = const QList<TrackField*>]' is deprecated: Use std::as_const() instead. []
       >   503 |         for(const TrackField *f : qAsConst(m_fields))
       >       |                                   ~~~~~~~~^~~~~~~~~~
       > /nix/store/cp30fin83aimfljxb5988bkn2micgi04-qtbase-6.9.0/include/QtCore/qttypetraits.h:40:45: note: declared here
       >    40 | constexpr typename std::add_const<T>::type &qAsConst(T &t) noexcept { return t; }
       >       |                                             ^~~~~~~~
       > [ 45%] Linking CXX shared library libqmmpui.so
       > [ 45%] Built target libqmmpui
       > make: *** [Makefile:136: all] Error 2
       For full logs, run:
         nix log /nix/store/kzflshmxa9jzfhz1psi3jf8n8mgigviw-qmmp-2.1.8.drv
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.2, NixOS, 25.05 (Warbler), 25.05.20250412.2631b0b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.1`
 - nixpkgs: `/nix/store/5ds20jm3x2s4z7wn3581r6lc9ybmh45b-source`

### Notify maintainers

@bjornfor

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
GitHub: https://github.com/NixOS/nixpkgs/issues/400026
