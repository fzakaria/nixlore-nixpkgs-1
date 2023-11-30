From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] simdutf: init at 4.0.5
Date: Thu, 30 Nov 2023 02:45:08 +0000
Message-ID: <270395.r1756542364@nixpkgs.nixlore.dev>
In-Reply-To: <270395@nixpkgs.nixlore.dev>
References: <270395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270395#pullrequestreview-1756542364
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

```
[100%] Linking CXX executable sutf
Undefined symbols for architecture arm64:
  "_iconv", referenced from:
      CommandLine::iconv_fallback(__sFILE*) in sutf.cpp.o
  "_iconv_close", referenced from:
      CommandLine::iconv_fallback(__sFILE*) in sutf.cpp.o
  "_iconv_open", referenced from:
      CommandLine::iconv_fallback(__sFILE*) in sutf.cpp.o
ld: symbol(s) not found for architecture arm64
clang-16: error: linker command failed with exit code 1 (use -v to see invocation)
```

`libiconv` needs to be added to `buildInputs` on aarch64-darwin. LGTM otherwise.
