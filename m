From: "iFreilicht" <iFreilicht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitversion: init at 5.12.0
Date: Sat, 09 Mar 2024 18:32:28 +0000
Message-ID: <289799.c1986943493@nixpkgs.nixlore.dev>
In-Reply-To: <289799@nixpkgs.nixlore.dev>
References: <289799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289799#issuecomment-1986943493
X-GitHub-Login: iFreilicht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hello, I don't understand why `platforms.windows` because currently Nix packages can't be installed directly into the os, just on a subsystem linux.

nixpkgs itself has support for windows, including POSIX-compatible environments on Windows such as MinGW and Cygwin. The Nix Package Manager doesn't support windows officially yet, but [it is already possible to compile nix on windows and then build packages from nixpkgs with it](https://ternaris.com/lab/nix-on-windows.html#compiling-on-and-for-windows).

There is [ongoing work on Nix to support windows](https://github.com/NixOS/nix/labels/windows), so knowing which packages in nixpkgs *should* work on windows can be very useful for testing.

Of course, this is not required. It seems the package doesn't properly work without additional changes even on macOS, so I doubt it would "just work" on Windows as well.

> For the second part have try to execute it into a git repository ?

> cwd in a git repo and execute git version.

Yes, I tried it in multiple different repos, and got the same error every time. I found this in my system logs:

```
kernel: (AppleSystemPolicy) ASP: Security policy would not allow process: 26376, /nix/store/y25a08bdkd43qfwi4rgczz2r8iv2dkgg-dotnet-gitversion-5.12.0/lib/dotnet-gitversion/dotnet-gitversion
```

I found no results for this error in the discourse or matrix. So yeah, I'd say let's not get hung up on this and get this merged.
