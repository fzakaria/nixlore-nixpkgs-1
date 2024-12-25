From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: xboxdrv
Date: Wed, 25 Dec 2024 13:32:11 +0000
Message-ID: <368119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368119
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

Steps to reproduce the behavior:

1. build *xboxdrv* on current nixpkgs-unstable (de1864217bfa9b5845f465e771e0ecb48b30e02d)

## Build log

Build Log
`nix log /nix/store/16aas80ng2a79g3fc9fnw7wfmdjd35js-xboxdrv-0.8.8.drv | sed 's/\x1B\[[0-9;]*[a-zA-Z]//g' | tail --lines=100 | xclip -selection clipboard`:
```
include/boost/lexical_cast/try_lexical_convert.hpp:67:20: error: ‘caster_type’ has not been declared
include/boost/lexical_cast/try_lexical_convert.hpp: In function ‘bool boost::conversion::detail::try_lexical_convert(const CharacterT*, std::size_t, Target&)’:
include/boost/lexical_cast/try_lexical_convert.hpp:74:32: error: ‘is_character’ is not a member of ‘boost::detail’
include/boost/lexical_cast/try_lexical_convert.hpp:74:55: error: expected primary-expression before ‘>’ token
include/boost/type_traits/is_const.hpp:37:11: note: ‘boost::is_const’ declared here
include/boost/function/function_template.hpp:568:81: error: expected primary-expression before ‘>’ token
include/boost/lexical_cast/try_lexical_convert.hpp:74:58: error: ‘::value’ has not been declared
include/boost/lexical_cast/try_lexical_convert.hpp:73:13: error: there are no arguments to ‘static_assert’ that depend on a template parameter, so a declaration of ‘static_assert’ must be available []8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-fpermissive-fpermissive]8;;]
include/boost/lexical_cast.hpp: At global scope:
include/boost/lexical_cast.hpp:83:38: error: ‘char16_t’ does not name a type
include/boost/lexical_cast.hpp:90:38: error: ‘char32_t’ does not name a type
include/boost/lexical_cast.hpp:90:19: error: redefinition of ‘template<class Target> Target boost::lexical_cast(const int*, std::size_t)’
include/boost/lexical_cast.hpp:83:19: note: ‘template<class Target> Target boost::lexical_cast(const int*, std::size_t)’ previously declared here
include/boost/function/function_template.hpp:568:84: error: ‘::value’ has not been declared
include/boost/function/function_template.hpp:569:64: error: ‘is_volatile’ is not a member of ‘std’; did you mean ‘boost::is_volatile’?
include/boost/type_traits/is_volatile.hpp:37:11: note: ‘boost::is_volatile’ declared here
include/boost/function/function_template.hpp:569:87: error: expected primary-expression before ‘>’ token
include/boost/function/function_template.hpp:569:90: error: ‘::value’ has not been declared
include/boost/function/function_template.hpp: At global scope:
include/boost/function/function_template.hpp:704:18: error: ‘is_trivially_copyable’ has not been declared in ‘std’
include/boost/function/function_template.hpp:751:44: error: ‘enable_if’ in namespace ‘std’ does not name a template type
include/boost/function/function_template.hpp:751:44: note: ‘std::enable_if’ is only available from C++11 onwards
include/boost/function/function_template.hpp:751:53: error: expected ‘,’ or ‘...’ before ‘<’ token
include/boost/function/function_template.hpp:761:44: error: ‘enable_if’ in namespace ‘std’ does not name a template type
include/boost/function/function_template.hpp:761:44: note: ‘std::enable_if’ is only available from C++11 onwards
include/boost/function/function_template.hpp:761:53: error: expected ‘,’ or ‘...’ before ‘<’ token
include/boost/function/function_template.hpp:777:26: error: expected ‘,’ or ‘...’ before ‘&&’ token
include/boost/function/function_template.hpp:777:5: error: invalid constructor; you probably meant ‘boost::function_n<R, T> (const boost::function_n<R, T>&)’
include/boost/function/function_template.hpp:799:19: error: ‘enable_if’ in namespace ‘std’ does not name a template type
include/boost/function/function_template.hpp:799:19: note: ‘std::enable_if’ is only available from C++11 onwards
include/boost/function/function_template.hpp:799:28: error: expected unqualified-id before ‘<’ token
include/boost/function/function_template.hpp:851:37: error: expected ‘,’ or ‘...’ before ‘&&’ token
include/boost/function/function_template.hpp: In constructor ‘boost::function_n<R, T>::function_n(Functor, int)’:
include/boost/function/function_template.hpp:757:28: error: ‘move’ is not a member of ‘std’
include/boost/function/function_template.hpp:757:28: note: ‘std::move’ is only available from C++11 onwards
include/boost/function/function_template.hpp: In constructor ‘boost::function_n<R, T>::function_n(Functor, Allocator, int)’:
include/boost/function/function_template.hpp:767:30: error: ‘move’ is not a member of ‘std’
include/boost/function/function_template.hpp:767:30: note: ‘std::move’ is only available from C++11 onwards
include/boost/function/function_template.hpp: In member function ‘boost::function_n<R, T>::result_type boost::function_n<R, T>::operator()(T ...) const’:
include/boost/function/function_template.hpp:790:45: error: expected ‘>’ before ‘&&’ token
include/boost/function/function_template.hpp:790:45: error: expected ‘(’ before ‘&&’ token
include/boost/function/function_template.hpp:790:47: error: expected identifier before ‘>’ token
include/boost/function/function_template.hpp:790:51: error: expected ‘)’ before ‘...’ token
include/boost/function/function_template.hpp: In member function ‘boost::function_n<R, T>& boost::function_n<R, T>::operator=(boost::function_n<R, T>)’:
include/boost/function/function_template.hpp:853:12: error: ‘f’ was not declared in this scope
include/boost/function/function_template.hpp:858:27: error: ‘f’ was not declared in this scope
include/boost/function/function_template.hpp: In member function ‘void boost::function_n<R, T>::assign_to(Functor)’:
include/boost/function/function_template.hpp:940:40: error: ‘move’ is not a member of ‘std’
include/boost/function/function_template.hpp:940:40: note: ‘std::move’ is only available from C++11 onwards
include/boost/function/function_template.hpp:943:38: error: ‘is_trivially_copyable’ is not a member of ‘boost::detail::function’
include/boost/function/function_template.hpp:943:67: error: expected primary-expression before ‘>’ token
include/boost/function/function_template.hpp:943:70: error: ‘::value’ has not been declared
include/boost/function/function_template.hpp: In member function ‘void boost::function_n<R, T>::assign_to_a(Functor, Allocator)’:
include/boost/function/function_template.hpp:973:42: error: ‘move’ is not a member of ‘std’
include/boost/function/function_template.hpp:973:42: note: ‘std::move’ is only available from C++11 onwards
include/boost/function/function_template.hpp:976:38: error: ‘is_trivially_copyable’ is not a member of ‘boost::detail::function’
include/boost/function/function_template.hpp:976:67: error: expected primary-expression before ‘>’ token
include/boost/function/function_template.hpp:976:70: error: ‘::value’ has not been declared
include/boost/function/function_template.hpp: At global scope:
include/boost/function/function_template.hpp:1080:27: error: ‘enable_if’ in namespace ‘std’ does not name a template type
include/boost/function/function_template.hpp:1080:27: note: ‘std::enable_if’ is only available from C++11 onwards
include/boost/function/function_template.hpp:1080:36: error: expected ‘,’ or ‘...’ before ‘<’ token
include/boost/function/function_template.hpp:1089:27: error: ‘enable_if’ in namespace ‘std’ does not name a template type
include/boost/function/function_template.hpp:1089:27: note: ‘std::enable_if’ is only available from C++11 onwards
include/boost/function/function_template.hpp:1089:36: error: expected ‘,’ or ‘...’ before ‘<’ token
include/boost/function/function_template.hpp:1104:21: error: expected ‘,’ or ‘...’ before ‘&&’ token
include/boost/function/function_template.hpp:1104:3: error: invalid constructor; you probably meant ‘boost::function<R(T ...)> (const boost::function<R(T ...)>&)’
include/boost/function/function_template.hpp:1105:21: error: expected ‘,’ or ‘...’ before ‘&&’ token
include/boost/function/function_template.hpp:1113:33: error: expected ‘,’ or ‘...’ before ‘&&’ token
include/boost/function/function_template.hpp:1120:17: error: ‘enable_if’ in namespace ‘std’ does not name a template type
include/boost/function/function_template.hpp:1120:17: note: ‘std::enable_if’ is only available from C++11 onwards
include/boost/function/function_template.hpp:1120:26: error: expected unqualified-id before ‘<’ token
include/boost/function/function_template.hpp:1141:33: error: expected ‘,’ or ‘...’ before ‘&&’ token
include/boost/function/function_template.hpp: In constructor ‘boost::function<R(T ...)>::function(Functor, int)’:
include/boost/function/function_template.hpp:1084:20: error: ‘move’ is not a member of ‘std’
include/boost/function/function_template.hpp:1084:20: note: ‘std::move’ is only available from C++11 onwards
include/boost/function/function_template.hpp: In constructor ‘boost::function<R(T ...)>::function(Functor, Allocator, int)’:
include/boost/function/function_template.hpp:1093:20: error: ‘move’ is not a member of ‘std’
include/boost/function/function_template.hpp:1093:20: note: ‘std::move’ is only available from C++11 onwards
include/boost/function/function_template.hpp: In constructor ‘boost::function<R(T ...)>::function(base_type)’:
include/boost/function/function_template.hpp:1105:59: error: expected ‘>’ before ‘&&’ token
include/boost/function/function_template.hpp:1105:59: error: expected ‘(’ before ‘&&’ token
include/boost/function/function_template.hpp:1105:61: error: expected identifier before ‘>’ token
include/boost/function/function_template.hpp:1105:63: error: ‘f’ was not declared in this scope
include/boost/function/function_template.hpp:1107:3: error: expected ‘{’ at end of input
include/boost/function/function_template.hpp: In member function ‘boost::function<R(T ...)>::self_type& boost::function<R(T ...)>::operator=(self_type)’:
include/boost/function/function_template.hpp:1115:14: error: expected primary-expression before ‘(’ token
include/boost/function/function_template.hpp:1115:36: error: expected ‘>’ before ‘&&’ token
include/boost/function/function_template.hpp:1115:36: error: expected ‘(’ before ‘&&’ token
include/boost/function/function_template.hpp:1115:38: error: expected identifier before ‘>’ token
include/boost/function/function_template.hpp:1115:40: error: ‘f’ was not declared in this scope
include/boost/function/function_template.hpp: In member function ‘boost::function<R(T ...)>::self_type& boost::function<R(T ...)>::operator=(base_type)’:
include/boost/function/function_template.hpp:1143:14: error: expected primary-expression before ‘(’ token
include/boost/function/function_template.hpp:1143:36: error: expected ‘>’ before ‘&&’ token
include/boost/function/function_template.hpp:1143:36: error: expected ‘(’ before ‘&&’ token
include/boost/function/function_template.hpp:1143:38: error: expected identifier before ‘>’ token
include/boost/function/function_template.hpp:1143:40: error: ‘f’ was not declared in this scope
scons: *** [src/evdev_controller.o] Error 1
scons: *** [src/button_event.o] Error 1
scons: building terminated because of errors.
```
## Additional context

@Madouura @Steinhagen This breaks Lutris.

## Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.5, NixOS, 25.05 (Warbler), 25.05.20241217.4989a24`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - channels(root): `""`
 - nixpkgs: `/nix/store/9bdl6wa2qck3q0f7l892plk5lwy3pvx1-source`

## Notify maintainers

@infinisil

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/368119
