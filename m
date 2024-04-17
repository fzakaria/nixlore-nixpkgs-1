From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages_{18,git}: enable modules
Date: Wed, 17 Apr 2024 05:14:23 +0000
Message-ID: <303956.c2060367484@nixpkgs.nixlore.dev>
In-Reply-To: <303956@nixpkgs.nixlore.dev>
References: <303956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303956#issuecomment-2060367484
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting error on ofborg for `aarch64-linux`:
```
aarch64-unknown-linux-gnu-ld: error: undefined symbol: __aarch64_ldadd4_acq_rel
>>> referenced by stdlib_stdexcept.cpp
>>>               libcxxabi/src/CMakeFiles/cxxabi_shared_objects.dir/stdlib_stdexcept.cpp.o:(std::logic_error::~logic_error())
>>> referenced by stdlib_stdexcept.cpp
>>>               libcxxabi/src/CMakeFiles/cxxabi_shared_objects.dir/stdlib_stdexcept.cpp.o:(std::runtime_error::~runtime_error())
aarch64-unknown-linux-gnu-ld: error: undefined symbol: __aarch64_swp8_acq_rel
>>> referenced by cxa_default_handlers.cpp
>>>               libcxxabi/src/CMakeFiles/cxxabi_shared_objects.dir/cxa_default_handlers.cpp.o:(std::set_unexpected(void (*)()))
>>> referenced by cxa_default_handlers.cpp
>>>               libcxxabi/src/CMakeFiles/cxxabi_shared_objects.dir/cxa_default_handlers.cpp.o:(std::set_terminate(void (*)()))
>>> referenced by cxa_default_handlers.cpp
>>>               libcxxabi/src/CMakeFiles/cxxabi_shared_objects.dir/cxa_default_handlers.cpp.o:(std::set_new_handler(void (*)()))
aarch64-unknown-linux-gnu-ld: error: undefined symbol: __aarch64_ldadd8_acq_rel
>>> referenced by cxa_exception.cpp
>>>               libcxxabi/src/CMakeFiles/cxxabi_shared_objects.dir/cxa_exception.cpp.o:(__cxxabiv1::exception_cleanup_func(_Unwind_Reason_Code, _Unwind_Exception*))
>>> referenced by cxa_exception.cpp
>>>               libcxxabi/src/CMakeFiles/cxxabi_shared_objects.dir/cxa_exception.cpp.o:(__cxa_end_catch)
>>> referenced by cxa_exception.cpp
>>>               libcxxabi/src/CMakeFiles/cxxabi_shared_objects.dir/cxa_exception.cpp.o:(__cxa_decrement_exception_refcount)
>>> referenced 4 more times
clang++: error: linker command failed with exit code 1 (use -v to see invocation)
```
