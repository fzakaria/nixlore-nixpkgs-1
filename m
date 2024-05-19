From: "herberteuler" <herberteuler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can not open Mathematica's documentation file
Date: Sun, 19 May 2024 16:13:46 +0000
Message-ID: <312742.c2119289503@nixpkgs.nixlore.dev>
In-Reply-To: <312742@nixpkgs.nixlore.dev>
References: <312742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/312742#issuecomment-2119289503
X-GitHub-Login: herberteuler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have no idea why it try to find `libstdc++.so` in itself's local position.

The errors of unfound `libstdc++` symbols occur because `libstdc++` is currently made available through `LD_LIBRARY_PATH`. If the value used in `mathematica` is added to it, such errors as `CXXABI_1.3.8 not found` will not appear.
 
> BTW `strings /nix/store/81dsqkc6jvgfw250pwmqh9dfw02dbr9j-mathematica-14.0.0/libexec/Mathematica/SystemFiles/Libraries/Linux-x86-64/Qt/lib/libQt6Core.so.6 | rg Qt_6` gives:
> 
> ```
> qt_version_tag@Qt_6.4
> qt_version_tag@Qt_6.0
> qt_version_tag@Qt_6.2
> qt_version_tag@Qt_6.3
> Qt_6
> Qt_6_PRIVATE_API
> qt_version_tag@Qt_6.1
> qt_version_tag@@Qt_6.5
> Qt_6_PRIVATE_API
> Qt_6
> Qt_6.0
> Qt_6.1
> Qt_6.2
> Qt_6.3
> Qt_6.4
> Qt_6.5
> ```
> 
> Notably, `SystemOpen` (internally calls `` MathLink`CallFrontEnd@FrontEnd`SystemOpen ``) also triggers the same issue (emits a bunch of errors like `version 'Qt_6.7' not found (required by kde-open)`).

I cannot reproduce the issue myself: `SystemOpen` works as expected by opening a browser tab, although my `strings` output is the same as yours. Therefore, I have begun to believe the absence of Qt symbols in the above output may be normal, i.e., it does not lead to the issue you had.

The actual errors were reported by `kde-open` but not `Mathematica`. Which `kde-open` was used? What happens if you run `kde-open https://www.google.com`?
