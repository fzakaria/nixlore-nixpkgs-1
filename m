From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] treewide: support structuredAttrs in setup hooks
Date: Mon, 08 Jul 2024 19:04:42 +0000
Message-ID: <318614.c2214963480@nixpkgs.nixlore.dev>
In-Reply-To: <318614@nixpkgs.nixlore.dev>
References: <318614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318614#issuecomment-2214963480
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Regarding the CMake configuration setup hook, the original implementation prepends the default flags to the `cmkeFlags` shell variable through string concatenation, inherently prone to incorrect argument separation due to spaces, tabs, or newlines inside the definition value. The revised implementation in this PR inherits such a design pattern and its inherent weakness.
> 
> This is only the case for `structuredAttrs = false`, though. Once you set `structuredAttrs = true` and use `cmakeFlags = [ ... ]` in nix, you will have an array in bash, too. And `prependToVar` already does the right thing in this case.
> 
> > We should collect command-line arguments using Bash arrays whenever possible to fix such design flaws.
> 
> Yes, but changing the `structuredAttrs = false` case is out of scope for me here - there's just way too much to fix for that everywhere.
> 
> The long term goal would be to enable structuredAttrs by default at some point - and then all the whitespace issues should already have been taken care of that way.

I agree.



> ```shell
> cmakeDefaultFlags = (
>   "-DCMAKE_CXX_COMPILER=$CXX"
>   "-DCMAKE_C_COMPILER=$CC"
>   ...
> )
> ...
> concatTo flagsArray cmakeDefaultFlags cmakeFlags cmakeFlagsArray
>     
> ```

How brilliant!
