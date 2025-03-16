From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: ja2-stracciatella
Date: Sun, 16 Mar 2025 18:08:28 +0000
Message-ID: <390445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/390445
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

1. Run `nix build nixpkgs#ja2-stracciatella`
2. See failure

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/292715002

### Relevant log output
```console
error: builder for '/nix/store/i2f6ydrw5d0fh6r43x9cv2hfs7prs13s-ja2-stracciatella-0.21.0.drv' failed with exit code 2;
       last 50 log lines:
       > /nix/store/mvqms17lmnk2y53g9bvw0d2v1ns91396-sol2-3.5.0/include/sol/usertype_container.hpp:1389:35:   required from 'static int sol::container_detail::usertype_container_default<X, typename std::enable_if<sol::meta::all<sol::container_detail::is_forced_container<typename std::remove_cv<typename std::remove_reference<_Tp>::type>::type>, sol::meta::has_value_type<typename std::remove_cv<typename std::remove_reference<typename sol::container_detail::container_decay<typename std::remove_cv<typename std::remove_reference<_Tp>::type>::type>::type>::type>::type>, sol::meta::has_iterator<typename std::remove_cv<typename std::remove_reference<typename sol::container_detail::container_decay<typename std::remove_cv<typename std::remove_reference<_Tp>::type>::type>::type>::type>::type> >::value, void>::type>::ipairs(lua_State*) [with X = std::map<std::__cxx11::basic_string<char>, std::variant<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, int, float, bool> >; lua_State = lua_State]'
       >  1389 |                                 return pairs_associative<true>(is_assoc(), L_);
       >       |                                        ~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~
       > /nix/store/mvqms17lmnk2y53g9bvw0d2v1ns91396-sol2-3.5.0/include/sol/usertype_container_launch.hpp:137:22:   required from 'static int sol::container_detail::u_c_launch<X>::real_ipairs_traits(std::true_type, lua_State*) [with X = std::map<std::__cxx11::basic_string<char>, std::variant<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, int, float, bool> >; std::true_type = std::true_type; lua_State = lua_State]'
       >   137 |                                 return uc::ipairs(L);
       >       |                                        ~~~~~~~~~~^~~
       > /nix/store/mvqms17lmnk2y53g9bvw0d2v1ns91396-sol2-3.5.0/include/sol/usertype_container_launch.hpp:145:30:   required from 'static int sol::container_detail::u_c_launch<X>::real_ipairs_call(lua_State*) [with X = std::map<std::__cxx11::basic_string<char>, std::variant<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, int, float, bool> >; lua_State = lua_State]'
       >   145 |                                 return real_ipairs_traits(container_detail::has_traits_ipairs<uc>(), L);
       >       |                                        ~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
       > /nix/store/mvqms17lmnk2y53g9bvw0d2v1ns91396-sol2-3.5.0/include/sol/usertype_container_launch.hpp:290:74:   [ skipping 25 instantiation contexts, use -ftemplate-backtrace-limit=0 to disable ]
       > /nix/store/mvqms17lmnk2y53g9bvw0d2v1ns91396-sol2-3.5.0/include/sol/table_core.hpp:462:66:   required from 'sol::basic_table_core<<anonymous>, <template-parameter-1-2> >& sol::basic_table_core<<anonymous>, <template-parameter-1-2> >::traverse_set(Keys&& ...) [with Keys = {const char (&)[14], sol::function_arguments<sol::function_sig<>, std::map<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, std::variant<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, int, float, bool>, std::less<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > >, std::allocator<std::pair<const std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, std::variant<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, int, float, bool> > > > (&)(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >)>}; bool top_level = true; ref_t = sol::basic_reference<false>]'
       >   462 |                         traverse_set_deep<top_level, false, detail::insert_mode::none>(table_index, std::forward<Keys>(keys)...);
       >       |                         ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
       > /nix/store/mvqms17lmnk2y53g9bvw0d2v1ns91396-sol2-3.5.0/include/sol/table_core.hpp:469:17:   required from 'sol::basic_table_core<<anonymous>, <template-parameter-1-2> >& sol::basic_table_core<<anonymous>, <template-parameter-1-2> >::set(Args&& ...) [with Args = {const char (&)[14], sol::function_arguments<sol::function_sig<>, std::map<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, std::variant<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, int, float, bool>, std::less<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > >, std::allocator<std::pair<const std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, std::variant<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, int, float, bool> > > > (&)(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >)>}; bool top_level = true; ref_t = sol::basic_reference<false>]'
       >   469 |                                 traverse_set(std::forward<Args>(args)...);
       >       |                                 ~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~
       > /nix/store/mvqms17lmnk2y53g9bvw0d2v1ns91396-sol2-3.5.0/include/sol/table_core.hpp:665:7:   required from 'void sol::basic_table_core<<anonymous>, <template-parameter-1-2> >::set_fx(sol::types<>, Key&&, Fx&&, Args&& ...) [with Fx = std::map<std::__cxx11::basic_string<char>, std::variant<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, int, float, bool> > (&)(std::__cxx11::basic_string<char>); Key = const char (&)[14]; Args = {}; typename std::enable_if<std::integral_constant<bool, (! sol::meta::all<sol::meta::meta_detail::is_specialization_of<typename std::remove_cv<typename std::remove_cv<typename std::remove_reference<_Tuple>::type>::type>::type, sol::overload_set> >::value)>::value, sol::meta::enable_t>::type <anonymous> = sol::meta::enable_t::_; bool top_level = true; ref_t = sol::basic_reference<false>]'
       >   665 |                         set(std::forward<Key>(key), as_function_reference(std::forward<Fx>(fx), std::forward<Args>(args)...));
       >       |                         ~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
       > /nix/store/mvqms17lmnk2y53g9bvw0d2v1ns91396-sol2-3.5.0/include/sol/table_core.hpp:638:10:   required from 'sol::basic_table_core<<anonymous>, <template-parameter-1-2> >& sol::basic_table_core<<anonymous>, <template-parameter-1-2> >::set_function(Key&&, Args&& ...) [with Key = const char (&)[14]; Args = {std::map<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, std::variant<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, int, float, bool>, std::less<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > >, std::allocator<std::pair<const std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, std::variant<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, int, float, bool> > > > (&)(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >)}; bool top_level = true; ref_t = sol::basic_reference<false>]'
       >   638 |                         set_fx(types<>(), std::forward<Key>(key), std::forward<Args>(args)...);
       >       |                         ~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
       > /nix/store/mvqms17lmnk2y53g9bvw0d2v1ns91396-sol2-3.5.0/include/sol/state_view.hpp:823:23:   required from 'sol::state_view& sol::state_view::set_function(Key&&, Args&& ...) [with Args = {std::map<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, std::variant<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, int, float, bool>, std::less<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > >, std::allocator<std::pair<const std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, std::variant<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, int, float, bool> > > > (&)(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >)}; Key = const char (&)[14]]'
       >   823 |                         global.set_function(std::forward<Key>(key), std::forward<Args>(args)...);
       >       |                         ~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
       > /build/source/src/externalized/scripting/ScriptingExtensionsLua.cc:336:18:   required from here
       >   336 |         lua.set_function("GetGameStates", GetGameStates);
       >       |         ~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
       > /nix/store/mvqms17lmnk2y53g9bvw0d2v1ns91396-sol2-3.5.0/include/sol/usertype_container.hpp:1192:47: error: 'struct sol::container_detail::usertype_container_default<std::map<std::__cxx11::basic_string<char>, std::variant<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, int, float, bool> >, void>::iter' has no member named 'end'
       >  1192 |                                 auto& end = i.end();
       >       |                                             ~~^~~
       > Building CXX object CMakeFiles/ja2.dir/src/game/Laptop/IMP_Voices.cc.o
       > Building CXX object CMakeFiles/ja2.dir/src/game/Laptop/Insurance.cc.o
       > Building CXX object CMakeFiles/ja2.dir/src/game/Laptop/Insurance_Comments.cc.o
       > Building CXX object CMakeFiles/ja2.dir/src/game/Laptop/Insurance_Contract.cc.o
       > Building CXX object CMakeFiles/ja2.dir/src/game/Laptop/Insurance_Info.cc.o
       > Building CXX object CMakeFiles/ja2.dir/src/game/Laptop/Laptop.cc.o
       > Building CXX object CMakeFiles/ja2.dir/src/game/Laptop/Mercs.cc.o
       > Building CXX object CMakeFiles/ja2.dir/src/game/Laptop/Mercs_Account.cc.o
       > Building CXX object CMakeFiles/ja2.dir/src/game/Laptop/Mercs_Files.cc.o
       > Building CXX object CMakeFiles/ja2.dir/src/game/Laptop/Mercs_No_Account.cc.o
       > Building CXX object CMakeFiles/ja2.dir/src/game/Laptop/Personnel.cc.o
       > Building CXX object CMakeFiles/ja2.dir/src/game/Laptop/Store_Inventory.cc.o
       > Building CXX object CMakeFiles/ja2.dir/src/game/Strategic/Assignments.cc.o
       > Building CXX object CMakeFiles/ja2.dir/src/game/Strategic/Auto_Resolve.cc.o
       > Building CXX object CMakeFiles/ja2.dir/src/game/Strategic/Campaign_Init.cc.o
       > make[2]: *** [CMakeFiles/ja2.dir/build.make:303: CMakeFiles/ja2.dir/src/externalized/scripting/ScriptingExtensionsLua.cc.o] Error 1
       > make[2]: *** Waiting for unfinished jobs....
       > make[1]: *** [CMakeFiles/Makefile2:791: CMakeFiles/ja2.dir/all] Error 2
       > make: *** [Makefile:156: all] Error 2
       For full logs, run 'nix log /nix/store/i2f6ydrw5d0fh6r43x9cv2hfs7prs13s-ja2-stracciatella-0.21.0.drv'.
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.13.7, NixOS, 25.05 (Warbler), 25.05.20250315.c80f6a7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - nixpkgs: `/nix/store/alzxn3hjisc84hrlv44x6hni48crww26-source`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/390445
