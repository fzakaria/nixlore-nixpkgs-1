From: "JackKelly-Bellroy" <JackKelly-Bellroy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rdkafka: no longer supports SASL/SCRAM authentication
Date: Wed, 16 Jul 2025 07:29:56 +0000
Message-ID: <425304.c3077334789@nixpkgs.nixlore.dev>
In-Reply-To: <425304@nixpkgs.nixlore.dev>
References: <425304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425304#issuecomment-3077334789
X-GitHub-Login: JackKelly-Bellroy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did more digging and found that there's actually an inconsistency between the `mklove` and `cmake`-based build systems: https://github.com/confluentinc/librdkafka/issues/5143

If you build with `mklove`, you get `SASL_SCRAM` if you have OpenSSL; but the `cmake` system won't find it by default unless it also finds `pkg-config` and `cyrus-sasl`.

I hesitate to force it through by prepending `(lib.cmakeBool "WITH_SASL_SCRAM" true)` and `(lib.cmakeBool "WITH_SASL_OAUTHBEARER" true)` to `cmakeFlags` because then `SASL_SCRAM` and `SASL_OAUTHBEARER` don't get added to `BUILT_WITH`, which is compiled into the library and indicates available features. (Setting `-DWITH_SASL=ON` causes a build failure because of an `#include` for a `cyrus-sasl` header.)

I see a few ways to proceed:

1. Add `cyrus-sasl` per #425308
2. Roll back e9c57f8a3105d340923dfdcf795e860561b16a9f and go back to using the `mklove` build
3. Patch `CMakeLists.txt` to get `SASL_SCRAM` support without requiring `cyrus-sasl`
4. Push a build system fix through upstream, probably along the lines of my suggestions in the [upstream bug](https://github.com/confluentinc/librdkafka/issues/5143).

What would you like to do? I can help.
