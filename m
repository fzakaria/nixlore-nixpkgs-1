From: "t184256" <t184256@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: sunshine
Date: Sun, 19 Jan 2025 18:49:48 +0000
Message-ID: <375131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/375131
X-GitHub-Login: t184256
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

nix build --no-link 'github:NixOS/nixpkgs/7bc8bc7c8b9bf6a2f84696158c8a086c7aee9bf3#sunshine'

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/285527096

### Relevant log output
```console
/build/source/src/rtsp.cpp:93: error: expected ')' before '&' token
   93 |     socket_t(boost::asio::io_service &ios, std::function<void(tcp::socket &sock, launch_session_t &, msg_t &&)> &&handle_data_fn):
/build/source/src/rtsp.cpp:94: error: expected unqualified-id before ',' token
   94 |         handle_data_fn { std::move(handle_data_fn) }, sock { ios } {}
/build/source/src/rtsp.cpp:94: error: expected unqualified-id before '{' token
/build/source/src/rtsp.cpp:630: error: 'io_service' in namespace 'boost::asio' does not name a type; did you mean 'use_service'?
  630 |     boost::asio::io_service ios;
/build/source/src/rtsp.cpp:631: error: 'ios' was not declared in this scope; did you mean 'std::ios'?
  631 |     tcp::acceptor acceptor { ios };
In file included from /nix/store/gnf3mv68i5g6jmabnbbncsar3kbg13zd-gcc-14-20241116/include/c++/14-20241116/bits/shared_ptr.h:52,
                 from /nix/store/gnf3mv68i5g6jmabnbbncsar3kbg13zd-gcc-14-20241116/include/c++/14-20241116/memory:80,
                 from include/boost/asio/detail/memory.hpp:21,
                 from include/boost/asio/detail/handler_alloc_helpers.hpp:19,
                 from include/boost/asio/detail/executor_function.hpp:19,
                 from include/boost/asio/execution/any_executor.hpp:24,
                 from include/boost/asio/execution.hpp:19,
                 from include/boost/asio/any_completion_executor.hpp:22,
                 from include/boost/asio.hpp:20,
                 from /build/source/src/rtsp.cpp:15:
/nix/store/gnf3mv68i5g6jmabnbbncsar3kbg13zd-gcc-14-20241116/include/c++/14-20241116/iosfwd:134:41: note: 'std::ios' declared here
  134 |   typedef basic_ios<char>               ios;
      |                                         ^~~
/build/source/src/rtsp.cpp:631: error: could not convert '{<expression error>}' from '<brace-enclosed initializer list>' to 'boost::asio::ip::tcp::acceptor' {aka 'boost::asio::basic_socket_acceptor<boost::asio::ip::tcp>'}
  631 |     tcp::acceptor acceptor { ios };
/build/source/src/rtsp.cpp: In member function 'int rtsp_stream::rtsp_server_t::bind(net::af_e, uint16_t, boost::system::error_code&)':
/build/source/src/rtsp.cpp:443: error: 'ios' was not declared in this scope; did you mean 'std::ios'?
  443 |       next_socket = std::make_shared<socket_t>(ios, [this](tcp::socket &sock, launch_session_t &session, msg_t &&msg) {
/nix/store/gnf3mv68i5g6jmabnbbncsar3kbg13zd-gcc-14-20241116/include/c++/14-20241116/iosfwd:134:41: note: 'std::ios' declared here
  134 |   typedef basic_ios<char>               ios;
      |                                         ^~~
/build/source/src/rtsp.cpp: In member function 'void rtsp_stream::rtsp_server_t::iterate(std::chrono::duration<_Rep1, _Period1>)':
/build/source/src/rtsp.cpp:457: error: 'ios' was not declared in this scope; did you mean 'std::ios'?
  457 |       ios.run_one_for(timeout);
/nix/store/gnf3mv68i5g6jmabnbbncsar3kbg13zd-gcc-14-20241116/include/c++/14-20241116/iosfwd:134:41: note: 'std::ios' declared here
  134 |   typedef basic_ios<char>               ios;
      |                                         ^~~
/build/source/src/rtsp.cpp: In member function 'void rtsp_stream::rtsp_server_t::handle_accept(const boost::system::error_code&)':
/build/source/src/rtsp.cpp:502: error: 'ios' was not declared in this scope; did you mean 'std::ios'?
  502 |       next_socket = std::make_shared<socket_t>(ios, [this](tcp::socket &sock, launch_session_t &session, msg_t &&msg) {
/nix/store/gnf3mv68i5g6jmabnbbncsar3kbg13zd-gcc-14-20241116/include/c++/14-20241116/iosfwd:134:41: note: 'std::ios' declared here
  134 |   typedef basic_ios<char>               ios;
      |                                         ^~~
/build/source/src/rtsp.cpp: In member function 'void rtsp_stream::rtsp_server_t::clear(bool)':
/build/source/src/rtsp.cpp:594: error: 'ios' was not declared in this scope; did you mean 'std::ios'?
  594 |       if (all && !ios.stopped()) {
/nix/store/gnf3mv68i5g6jmabnbbncsar3kbg13zd-gcc-14-20241116/include/c++/14-20241116/iosfwd:134:41: note: 'std::ios' declared here
  134 |   typedef basic_ios<char>               ios;
      |                                         ^~~
make[3]: *** [CMakeFiles/sunshine.dir/build.make:275: CMakeFiles/sunshine.dir/src/rtsp.cpp.o] Error 1
make[3]: *** Waiting for unfinished jobs....
make[2]: *** [CMakeFiles/Makefile2:227: CMakeFiles/sunshine.dir/all] Error 2
make[1]: *** [CMakeFiles/Makefile2:234: CMakeFiles/sunshine.dir/rule] Error 2
make: *** [Makefile:190: sunshine] Error 2
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.67, NixOS, 25.05 (Warbler), 25.05.20250116.54c73ed`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - nixpkgs: `/nix/store/aqblls903yvbhvr5g69q766cnpxf3jak-source`

### Notify maintainers

@devusb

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
GitHub: https://github.com/NixOS/nixpkgs/issues/375131
