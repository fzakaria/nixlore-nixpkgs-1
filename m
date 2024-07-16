From: "oldshensheep" <oldshensheep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: libmambapy
Date: Tue, 16 Jul 2024 11:11:42 +0000
Message-ID: <327623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327623
X-GitHub-Login: oldshensheep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. `nix-build -A python312Packages.libmambapy`

### Build log
```
> nix-build -A python312Packages.libmambapy
...
...
[1/2] Building CXX object libmambapy/CMakeFiles/bindings.dir/src/main.cpp.o
/build/source/libmambapy/src/main.cpp: In function ‘void pybind11_init_bindings(pybind11::module_&)’:
/build/source/libmambapy/src/main.cpp:187:23: warning: ‘PyExtraPkgInfo’ is deprecated [-Wdeprecated-declarations]
  187 |     py::class_<MRepo::PyExtraPkgInfo>(m, "ExtraPkgInfo")
      |                       ^~~~~~~~~~~~~~
In file included from /build/source/libmambapy/src/main.cpp:26:
/nix/store/2nymzm4x1qr1rvxazis3vvi0s1y72vvp-libmamba-1.5.8/include/mamba/core/repo.hpp:80:31: note: declared here
   80 |         struct [[deprecated]] PyExtraPkgInfo
      |                               ^~~~~~~~~~~~~~
/build/source/libmambapy/src/main.cpp:189:58: warning: ‘PyExtraPkgInfo’ is deprecated [-Wdeprecated-declarations]
  189 |         .def_readwrite("noarch", &MRepo::PyExtraPkgInfo::noarch)
      |                                                          ^~~~~~
/nix/store/2nymzm4x1qr1rvxazis3vvi0s1y72vvp-libmamba-1.5.8/include/mamba/core/repo.hpp:80:31: note: declared here
   80 |         struct [[deprecated]] PyExtraPkgInfo
      |                               ^~~~~~~~~~~~~~
/build/source/libmambapy/src/main.cpp:190:60: warning: ‘PyExtraPkgInfo’ is deprecated [-Wdeprecated-declarations]
  190 |         .def_readwrite("repo_url", &MRepo::PyExtraPkgInfo::repo_url);
      |                                                            ^~~~~~~~
/nix/store/2nymzm4x1qr1rvxazis3vvi0s1y72vvp-libmamba-1.5.8/include/mamba/core/repo.hpp:80:31: note: declared here
   80 |         struct [[deprecated]] PyExtraPkgInfo
      |                               ^~~~~~~~~~~~~~
/build/source/libmambapy/src/main.cpp:198:44: warning: ‘void mamba::MRepo::py_add_extra_pkg_info(const std::map<std::__cxx11::basic_string<char>, PyExtraPkgInfo>&)’ is deprecated [-Wdeprecated-declarations]
  198 |         .def("add_extra_pkg_info", &MRepo::py_add_extra_pkg_info)
      |                                            ^~~~~~~~~~~~~~~~~~~~~
/nix/store/2nymzm4x1qr1rvxazis3vvi0s1y72vvp-libmamba-1.5.8/include/mamba/core/repo.hpp:91:9: note: declared here
   91 |         py_add_extra_pkg_info(const std::map<std::string, PyExtraPkgInfo>& additional_info);
      |         ^~~~~~~~~~~~~~~~~~~~~
/build/source/libmambapy/src/main.cpp:201:30: warning: ‘std::string_view mamba::MRepo::py_name() const’ is deprecated [-Wdeprecated-declarations]
  201 |         .def("name", &MRepo::py_name)
      |                              ^~~~~~~
/nix/store/2nymzm4x1qr1rvxazis3vvi0s1y72vvp-libmamba-1.5.8/include/mamba/core/repo.hpp:86:29: note: declared here
   86 |         [[deprecated]] auto py_name() const -> std::string_view;
      |                             ^~~~~~~
/build/source/libmambapy/src/main.cpp:202:34: warning: ‘std::tuple<int, int> mamba::MRepo::py_priority() const’ is deprecated [-Wdeprecated-declarations]
  202 |         .def("priority", &MRepo::py_priority)
      |                                  ^~~~~~~~~~~
/nix/store/2nymzm4x1qr1rvxazis3vvi0s1y72vvp-libmamba-1.5.8/include/mamba/core/repo.hpp:87:29: note: declared here
   87 |         [[deprecated]] auto py_priority() const -> std::tuple<int, int>;
      |                             ^~~~~~~~~~~
/build/source/libmambapy/src/main.cpp:203:30: warning: ‘std::size_t mamba::MRepo::py_size() const’ is deprecated [-Wdeprecated-declarations]
  203 |         .def("size", &MRepo::py_size)
      |                              ^~~~~~~
/nix/store/2nymzm4x1qr1rvxazis3vvi0s1y72vvp-libmamba-1.5.8/include/mamba/core/repo.hpp:89:29: note: declared here
   89 |         [[deprecated]] auto py_size() const -> std::size_t;
      |                             ^~~~~~~
/build/source/libmambapy/src/main.cpp:204:31: warning: ‘bool mamba::MRepo::py_clear(bool)’ is deprecated [-Wdeprecated-declarations]
  204 |         .def("clear", &MRepo::py_clear);
      |                               ^~~~~~~~
/nix/store/2nymzm4x1qr1rvxazis3vvi0s1y72vvp-libmamba-1.5.8/include/mamba/core/repo.hpp:88:29: note: declared here
   88 |         [[deprecated]] auto py_clear(bool reuse_ids) -> bool;
      |                             ^~~~~~~~
/build/source/libmambapy/src/main.cpp:220:52: warning: ‘std::pair<std::__cxx11::basic_string<char>, std::__cxx11::basic_string<char> > mamba::MTransaction::py_find_python_version() const’ is deprecated [-Wdeprecated-declarations]
  220 |         .def("find_python_version", &MTransaction::py_find_python_version)
      |                                                    ^~~~~~~~~~~~~~~~~~~~~~
In file included from /build/source/libmambapy/src/main.cpp:30:
/nix/store/2nymzm4x1qr1rvxazis3vvi0s1y72vvp-libmamba-1.5.8/include/mamba/core/transaction.hpp:63:60: note: declared here
   63 |         [[deprecated]] std::pair<std::string, std::string> py_find_python_version() const;
      |                                                            ^~~~~~~~~~~~~~~~~~~~~~
/build/source/libmambapy/src/main.cpp:239:37: warning: ‘void mamba::MSolver::py_set_libsolv_flags(const std::vector<std::pair<int, int> >&)’ is deprecated [-Wdeprecated-declarations]
  239 |         .def("set_flags", &MSolver::py_set_libsolv_flags)
      |                                     ^~~~~~~~~~~~~~~~~~~~
In file included from /build/source/libmambapy/src/main.cpp:28:
/nix/store/2nymzm4x1qr1rvxazis3vvi0s1y72vvp-libmamba-1.5.8/include/mamba/core/solver.hpp:91:29: note: declared here
   91 |         [[deprecated]] void py_set_libsolv_flags(const std::vector<std::pair<int, int>>& flags);
      |                             ^~~~~~~~~~~~~~~~~~~~
/build/source/libmambapy/src/main.cpp:240:47: warning: ‘void mamba::MSolver::py_set_postsolve_flags(const std::vector<std::pair<int, int> >&)’ is deprecated [-Wdeprecated-declarations]
  240 |         .def("set_postsolve_flags", &MSolver::py_set_postsolve_flags)
      |                                               ^~~~~~~~~~~~~~~~~~~~~~
/nix/store/2nymzm4x1qr1rvxazis3vvi0s1y72vvp-libmamba-1.5.8/include/mamba/core/solver.hpp:87:29: note: declared here
   87 |         [[deprecated]] void py_set_postsolve_flags(const std::vector<std::pair<int, int>>& flags);
      |                             ^~~~~~~~~~~~~~~~~~~~~~
[2/2] Linking CXX shared module libmambapy/bindings.cpython-312-x86_64-linux-gnu.so
lto-wrapper: warning: using serial compilation of 16 LTRANS jobs
lto-wrapper: note: see the ‘-flto’ option documentation for more information
evaling implicit 'postBuild' string hook
/nix/store/fmlzkawkg1wxx2r27pa7vyfy5sm6nh5r-python-relax-deps-hook/nix-support/setup-hook: line 78: pushd: dist: No such file or directory
/nix/store/5r0df66ikad3xw06azlqvswcvncll8wa-stdenv-linux/setup: line 193: pop_var_context: head of shell_variables not a function context


```
### Additional context

Add any other context about the problem here.

### Notify maintainers

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
- system: `"x86_64-linux"`
 - host os: `Linux 6.6.36, NixOS, 24.11 (Vicuna), 24.11.20240703.9f4128e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.4`
 - channels(root): `"home-manager, nixos, nixpkgs"`
 - nixpkgs: `/nix/store/dk2rpyb6ndvfbf19bkb2plcz5y3k8i5v-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/327623
