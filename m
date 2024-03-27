From: "sjau" <sjau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Flexget fails to build on nixos unstable
Date: Wed, 27 Mar 2024 08:35:48 +0000
Message-ID: <299443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299443
X-GitHub-Login: sjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Flexget fails to build

### Steps To Reproduce
1. Add flexget to your configuration.nix
2. Try to rebuild
3. NixOS fails to build flexget
```
======================= 16 deselected, 2 errors in 0.63s =======================
/nix/store/c8dj731bkcdzhgrpawhc8qvdgls4xfjv-stdenv-linux/setup: line 1578: pop_var_context: head of shell_variables not a function context
warning: collision between `/nix/store/2ksh88m9fnnmj8xn5a2a0z2q9vakbjpj-glibc-2.38-44-bin/bin/ldconfig' and `/nix/store/i9l6b5i8y7g249pa3lsr9i64jsgk4gfk-ldconfig/bin/ldconfig'
warning: collision between `/nix/store/1rm6sr6ixxzipv5358x0cmaw8rs84g2j-glibc-2.38-44/lib/locale/locale-archive' and `/nix/store/0jh79bkd9wfzxih1ci476b71x1b5jclc-glibc-locales-2.38-44/lib/locale/locale-archive'
building '/nix/store/yzl3s3lh1lhby6i8j1aryg0w6p7sfj4j-rspamd-overrides-worker-controller.inc.drv'...
../../../rak/priority_queue.h: In instantiation of 'rak::priority_queue<Value, Compare, Equal, Alloc>::iterator rak::priority_queue<Value, Compare, Equal, Alloc>::find(const Key&) [with Key = rak::priority_item*; Value = rak::priority_item*; Compare = rak::priority_compare; Equal = std::equal_to<rak::priority_item*>; Alloc = rak::cacheline_allocator<rak::priority_item*>; iterator = std::vector<rak::priority_item*, rak::cacheline_allocator<rak::priority_item*> >::iterator]':
../../../rak/priority_queue_default.h:113:18:   required from here
../../../rak/priority_queue.h:84:53: warning: 'std::binder2nd<_Operation> std::bind2nd(const _Operation&, const _Tp&) [with _Operation = equal_to<rak::priority_item*>; _Tp = rak::priority_item*]' is deprecated: use 'std::bind' instead [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations8;;]
   84 |     return std::find_if(begin(), end(), std::bind2nd(m_equal, key));
      |                                         ~~~~~~~~~~~~^~~~~~~~~~~~~~
/nix/store/rqga421d43q40blrrgmiw820p01a4nba-gcc-13.2.0/include/c++/13.2.0/backward/binders.h:172:5: note: declared here
  172 |     bind2nd(const _Operation& __fn, const _Tp& __x)
      |     ^~~~~~~
In file included from /nix/store/rqga421d43q40blrrgmiw820p01a4nba-gcc-13.2.0/include/c++/13.2.0/bits/stl_function.h:1438,
                 from /nix/store/rqga421d43q40blrrgmiw820p01a4nba-gcc-13.2.0/include/c++/13.2.0/string:49,
                 from ./../../data/socket_file.h:40,
                 from file_manager.cc:41:
/nix/store/rqga421d43q40blrrgmiw820p01a4nba-gcc-13.2.0/include/c++/13.2.0/backward/binders.h:172:5: note: declared here
  172 |     bind2nd(const _Operation& __fn, const _Tp& __x)
      |     ^~~~~~~
In file included from /nix/store/rqga421d43q40blrrgmiw820p01a4nba-gcc-13.2.0/include/c++/13.2.0/bits/stl_algobase.h:64,
                 from /nix/store/rqga421d43q40blrrgmiw820p01a4nba-gcc-13.2.0/include/c++/13.2.0/algorithm:60,
                 from block.cc:39:
/nix/store/rqga421d43q40blrrgmiw820p01a4nba-gcc-13.2.0/include/c++/13.2.0/bits/stl_pair.h:187:12: note: 'rak::partial_queue::size_pair_type' {aka 'struct std::pair<short unsigned int, short unsigned int>'} declared here
  187 |     struct pair
      |            ^~~~
../../../rak/priority_queue_default.h:56:7: note: in C++11 destructors default to 'noexcept'
In file included from ../../../rak/priority_queue_default.h:42,
                 from ./../../manager.h:42,
                 from file_list.cc:63:
../../../rak/priority_queue.h: At global scope:
../../../rak/priority_queue.h:117:17: warning: 'template<class _Category, class _Tp, class _Distance, class _Pointer, class _Reference> struct std::iterator' is deprecated [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations8;;]
  117 |   : public std::iterator<std::forward_iterator_tag, void, void, void, void> {
      |                 ^~~~~~~~
In file included from /nix/store/rqga421d43q40blrrgmiw820p01a4nba-gcc-13.2.0/include/c++/13.2.0/bits/stl_algobase.h:65,
                 from /nix/store/rqga421d43q40blrrgmiw820p01a4nba-gcc-13.2.0/include/c++/13.2.0/algorithm:60,
                 from file_list.cc:41:
/nix/store/rqga421d43q40blrrgmiw820p01a4nba-gcc-13.2.0/include/c++/13.2.0/bits/stl_iterator_base_types.h:127:34: note: declared here
  127 |     struct _GLIBCXX17_DEPRECATED iterator
      |                                  ^~~~~~~~
../../../rak/priority_queue_default.h: In destructor 'rak::priority_item::~priority_item()':
error: builder for '/nix/store/bfsq4iq5k9wxmqhmywqvvxqg5f0vxic7-python3.11-rpyc-6.0.0.drv' failed with exit code 2
error: 1 dependencies of derivation '/nix/store/m9jlsms6b49vaan759bnqd4jbh8gnxzd-flexget-3.11.25.drv' failed to build
``

### Expected behavior
Rebuilding does not cause any failures to build

### Additional context
Add any other context about the problem here.

### Notify maintainers
@marsam 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.21, NixOS, 24.05 (Uakari), 24.05pre596105.0ad13a683344`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/299443
