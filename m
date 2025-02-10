From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lldb: Fix dependency cycle between `out` and `lib` outputs
Date: Mon, 10 Feb 2025 03:15:13 +0000
Message-ID: <380775.c2646827252@nixpkgs.nixlore.dev>
In-Reply-To: <380775@nixpkgs.nixlore.dev>
References: <380775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380775#issuecomment-2646827252
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LLVM 17 tblgen fails to build with some C++ errors:
```
In file included from /build/llvm-tblgen-src-17.0.6/clang/include/clang/Basic/TokenKinds.h:51:
/build/llvm-tblgen-src-17.0.6/clang/include/clang/Basic/TokenKinds.def:23:26: error: pasting "kw_" and "[" does not give a valid preprocessing token
   23 | #define KEYWORD(X,Y) TOK(kw_ ## X)
      |                          ^~~
/build/llvm-tblgen-src-17.0.6/clang/include/clang/Basic/TokenKinds.def:756:30: note: in expansion of macro 'KEYWORD'
  756 | #define KEYWORD_ATTRIBUTE(X) KEYWORD(X, KEYALL)
      |                              ^~~~~~~
/build/llvm-tblgen-src-17.0.6/llvm/build/tools/clang/include/clang/Basic/AttrTokenKinds.inc:9:1: note: in expansion of macro 'KEYWORD_ATTRIBUTE'
    9 | KEYWORD_ATTRIBUTE(__arm_streaming)
      | ^~~~~~~~~~~~~~~~~
/build/llvm-tblgen-src-17.0.6/llvm/build/tools/clang/include/clang/Basic/AttrTokenKinds.inc:9:19: warning: 'streaming' attribute only applies to function types [-Wattributes]
    9 | KEYWORD_ATTRIBUTE(__arm_streaming)
      |                   ^~~~~~~~~~~~~~~
/build/llvm-tblgen-src-17.0.6/clang/include/clang/Basic/TokenKinds.h:26:16: note: in definition of macro 'TOK'
   26 | #define TOK(X) X,
      |                ^
/build/llvm-tblgen-src-17.0.6/clang/include/clang/Basic/TokenKinds.def:756:30: note: in expansion of macro 'KEYWORD'
  756 | #define KEYWORD_ATTRIBUTE(X) KEYWORD(X, KEYALL)
      |                              ^~~~~~~
/build/llvm-tblgen-src-17.0.6/llvm/build/tools/clang/include/clang/Basic/AttrTokenKinds.inc:9:1: note: in expansion of macro 'KEYWORD_ATTRIBUTE'
    9 | KEYWORD_ATTRIBUTE(__arm_streaming)
      | ^~~~~~~~~~~~~~~~~
/build/llvm-tblgen-src-17.0.6/llvm/build/tools/clang/include/clang/Basic/AttrTokenKinds.inc: In function 'constexpr bool clang::tok::isRegularKeywordAttribute(TokenKind)':
/build/llvm-tblgen-src-17.0.6/clang/include/clang/Basic/TokenKinds.h:112:44: error: 'kw___arm_streaming' is not a member of 'clang::tok'
  112 | #define KEYWORD_ATTRIBUTE(X) || (K == tok::kw_##X)
      |                                            ^~~
/build/llvm-tblgen-src-17.0.6/llvm/build/tools/clang/include/clang/Basic/AttrTokenKinds.inc:9:1: note: in expansion of macro 'KEYWORD_ATTRIBUTE'
    9 | KEYWORD_ATTRIBUTE(__arm_streaming)
      | ^~~~~~~~~~~~~~~~~
```
