From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_9: remove due to age
Date: Tue, 09 Apr 2024 05:39:11 +0000
Message-ID: <302750.c2044185512@nixpkgs.nixlore.dev>
In-Reply-To: <302750@nixpkgs.nixlore.dev>
References: <302750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302750#issuecomment-2044185512
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `xeus-cling` isn't compatible with recent versions of LLVM yet, so probably should be marked as broken. Or there's a simple fix, from [jupyter-xeus/xeus-cling#513](https://github.com/jupyter-xeus/xeus-cling/issues/513):
> 
> ```
>   postPatch = ''
>     substituteInPlace src/xmagics/executable.cpp \
>       --replace "getDataLayout" "getDataLayoutString"
>     substituteInPlace src/xmagics/execution.cpp \
>       --replace "simplisticCastAs" "castAs"
>     substituteInPlace src/xmime_internal.hpp \
>       --replace "code.str()" "code.str().str()"
>   '';
> ```

The patch just seems simpler.
