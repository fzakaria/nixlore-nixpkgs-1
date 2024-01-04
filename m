From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking issue: superfluous use of `pname`
Date: Thu, 04 Jan 2024 04:07:38 +0000
Message-ID: <277994.c1876282403@nixpkgs.nixlore.dev>
In-Reply-To: <277994@nixpkgs.nixlore.dev>
References: <277994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/277994#issuecomment-1876282403
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 3\. 3. This overcomplicates the use of `override*` functionalities

Why? If we are using `rec { .. }`, referencing `pname` explicitly NOT carries any runtime dependency, and `override` will not affect them. I can understand you want them to be explicitly independent. But I'd argue that only `repo = finalAttrs.pname` deserves a mass fix, and I cannot find any of these in #278611 after a quick glance.

I also want to list some counter reasons:

1. Nix has variables, so just use it.
2. The repository name is *expected* to be the project name, and `pname` is also *expected* to be the project name, at most differs in prefix or postfix (eg. `llvm` - `llvm-project`, `libfuse` - `fuse`). So they are *expected* to be connected.
3. It's common for them to be the same. I failed to randomly come up a package with repository name totally unrelated to its `pname`.
    > A typical example is OpenMSX.

    Fortunately (unfortunately?), GitHub repo name and user name are case-insensitive. I've seen `nixos/nixpkgs` a lot, [even inside `nixpkgs`](https://github.com/search?q=repo%3ANixOS%2Fnixpkgs%20github.com%2Fnixos%2Fnixpkgs&type=code). Ideally, they should be corrected, but they does NOT cause any actual issue except for ones with OCD (like me?). Mass trivial changes are not ideal either.
4. More repetition = more error possibilities. We have to write the package name 4 times with `all-packages.nix` (2 in all-packages, 1 for file name, 1 in `pname`), and 2 times with `by-name` (1 for file name, 1 in `pname`). Spliting `repo` and `pname` will bring it back to 3 times.
