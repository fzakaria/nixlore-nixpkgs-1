From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libayatana-common: Enable Lomiri features
Date: Fri, 12 Jan 2024 18:31:28 +0000
Message-ID: <262118.c1889770611@nixpkgs.nixlore.dev>
In-Reply-To: <262118@nixpkgs.nixlore.dev>
References: <262118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262118#issuecomment-1889770611
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, well I reran `nixpkgs-review` locally, and it complained when building `lomiri.lomiri-api`:
```
In file included from /build/source/include/lomiri/util/GlibMemory.h:28,
                 from /build/source/test/gtest/lomiri/util/GlibMemory/GlibMemory_test.cpp:19:
/build/source/include/lomiri/util/ResourcePtr.h: In member function 'R lomiri::util::ResourcePtr<R, D>::release()':
/build/source/include/lomiri/util/ResourcePtr.h:390:20: error: 'logic_error' is not a member of 'std'
  390 |         throw std::logic_error("release() called on ResourcePtr without resource");
      |                    ^~~~~~~~~~~
/build/source/include/lomiri/util/ResourcePtr.h:23:1: note: 'std::logic_error' is defined in header '<stdexcept>'; did you forget to '#include <stdexcept>'?
   22 | #include <mutex>
  +++ |+#include <stdexcept>
   23 | #include <type_traits>
```
So you can save yourself a `nixpkgs-review`, the PR is borked as-is until `lomiri.lomiri-api` is fixed. :sweat_smile:
