From: "bryango" <bryango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] python311Packages.levenshtein: fetch submodules
Date: Thu, 25 Jan 2024 10:32:12 +0000
Message-ID: <283726.c1909859486@nixpkgs.nixlore.dev>
In-Reply-To: <283726@nixpkgs.nixlore.dev>
References: <283726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283726#issuecomment-1909859486
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > The nixpkgs `rapidfuzz-cpp` is kept in buildInputs, which enables us to seamlessly switch back to it when levenshtein catches up in the future.
> 
> I probably wouldn't do that, at least not this way. But let's hear feedback from others.

Indeed, this seems a bit flaky (no pun intended), but upstream has a nice logic to detect system supplied dependencies and only uses vendored ones if they are not found:

https://github.com/rapidfuzz/Levenshtein/blob/main/CMakeLists.txt
```cmake
find_package(rapidfuzz 2.0.0 QUIET)
if (rapidfuzz_FOUND)
    message(STATUS "Using system supplied version of rapidfuzz-cpp")
else()
    message(STATUS "Using packaged version of rapidfuzz-cpp")
    add_subdirectory(extern/rapidfuzz-cpp)
endif()
```
So I guess it would be okay, this time? I'll also wait for feedbacks and change accordingly.
