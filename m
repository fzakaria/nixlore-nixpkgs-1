From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] sanitiseHeaderPathsHook: init
Date: Mon, 23 Jun 2025 16:26:17 +0000
Message-ID: <418819.c2997121282@nixpkgs.nixlore.dev>
In-Reply-To: <418819@nixpkgs.nixlore.dev>
References: <418819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418819#issuecomment-2997121282
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think you’re just forgetting what C++ is like – the headers include tons of code. e.g., in `<optional>`:
```c++
      // The _M_get operations have _M_engaged as a precondition.
      constexpr _Tp&
      _M_get() noexcept
      {
        __glibcxx_assert(this->_M_is_engaged());
        return static_cast<_Dp*>(this)->_M_payload._M_get();
      }
```
which calls through to:
```c++
// Assert.
#ifdef _GLIBCXX_VERBOSE_ASSERT
namespace std
{
#pragma GCC visibility push(default)
  // Don't use <cassert> because this should be unaffected by NDEBUG.
  extern "C++" _GLIBCXX_NORETURN
  void
  __glibcxx_assert_fail /* Called when a precondition violation is detected. */
    (const char* __file, int __line, const char* __function,
     const char* __condition)
  _GLIBCXX_NOEXCEPT;
#pragma GCC visibility pop
}
# define _GLIBCXX_ASSERT_FAIL(_Condition)                               \
  std::__glibcxx_assert_fail(__FILE__, __LINE__, __PRETTY_FUNCTION__,   \
                             #_Condition)
#else // ! VERBOSE_ASSERT
# define _GLIBCXX_ASSERT_FAIL(_Condition) __builtin_abort()
#endif

#if defined(_GLIBCXX_ASSERTIONS)
// When _GLIBCXX_ASSERTIONS is defined we enable runtime assertion checks.
// These checks will also be done during constant evaluation.
# define __glibcxx_assert(cond)                                         \
  do {                                                                  \
    if (__builtin_expect(!bool(cond), false))                           \
      _GLIBCXX_ASSERT_FAIL(cond);                                       \
  } while (false)
```
which means that programs using `<optional>` get the path to that header file included in their binary, and therefore depend on all of GCC at runtime. The existing examples of Boost and the Facebook libraries show that this is not just a `libstdc++` quirk but instead a pervasive thing in C++ libraries.
