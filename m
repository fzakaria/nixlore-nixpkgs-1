From: "smaret" <smaret@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cpp version provided by Clang fails to process fortran files
Date: Sat, 05 Dec 2026 12:23:09 +0000
Message-ID: <304528.c7437904713@nixpkgs.nixlore.dev>
In-Reply-To: <304528@nixpkgs.nixlore.dev>
References: <304528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/304528#issuecomment-7437904713
X-GitHub-Login: smaret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After some tests, I found that this behavior is not related to Nixpkgs' Clang version, but to Apple's version; Apple applies a small patch that forces the preprocessor to treat every input as C, regardless of the extension. On the other hand, Nixpkgs uses the generic Clang preprocessor, that passes the `-x f95-cpp-input` for `.f90` files. Since this flag is not recognized by the `clang` frontend, it produces an empty file.

A workaround is to preprocess Fortran files with GFortran's preprocessor.
