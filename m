From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xbill, motif: fix clang build
Date: Sun, 26 May 2024 07:37:09 +0000
Message-ID: <314766.c2132110536@nixpkgs.nixlore.dev>
In-Reply-To: <314766@nixpkgs.nixlore.dev>
References: <314766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314766#issuecomment-2132110536
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are you sure they're benign? My understanding is that they'll only be benign if all implicitly declared functions return int, and take int for all arguments (or at least an equally sized type). (There's a reason Clang has made this an error by default.)
> 
> The right way to fix this would be to make sure there aren't any implicitly defined functions. I did that for Linux in #302635, but apparently it still needs some work for macOS.

i did build on linux with clangStdenv for motif and xbill and implicit functions are usually due to missing the string.h and the warning is also present when compiling with gcc so it doesn't seem like it is fixed on linux but has the same issue. so yes, i believe that the behaviour for gcc and clang is now identical, as they are both ignoring the error.

[edit] as for the the function definition i thought that the size of the arguments is inferred from the argument type and the return value ~is an int~ is also inferred. i'd have to verify as i've never personally written c code which relies on using implicit function definitions but promotions are similar to variadic args like printf https://en.cppreference.com/w/c/language/operator_other#Function_call
