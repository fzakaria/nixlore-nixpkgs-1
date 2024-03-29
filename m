From: "KubC08" <KubC08@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: The Nix package produces an invalid dev include directory
Date: Fri, 29 Mar 2024 21:41:29 +0000
Message-ID: <300092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/300092
X-GitHub-Login: KubC08
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Upon using the Nix package within "buildInputs" and using one of the headers that calls upon value/context.hh, there is always an error that "util.hh" could not be found. Upon viewing the store directory of nix/include/nix directory, there is a clear util.hh however the problematic header is inside value/context.hh which does not contain a util.hh file.

Attempting to use a newer version of Nix (higher than 2.18) the error changes to "comparator.hh" missing in the same file.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Include nix in "buildInputs" of a package
2. Add code that uses anything within libexpr (primops.hh)
3. Run "nix build" on the package

### Expected behavior
The package would build normally.

### Screenshots
![image](https://github.com/NixOS/nixpkgs/assets/54985640/a310bc44-ef4c-40d7-b7f0-722b100d4ecd)
![image](https://github.com/NixOS/nixpkgs/assets/54985640/fb2b824b-b045-4102-a31c-acb4e52b3de7)

### Additional context
None.

### Notify maintainers
@eelcovisser @lovesegfault @Artturin @Ma27 

### Metadata
```nix
{
	lib,
	stdenv,
	premake5,
	gcc,
	gnumake,
	nix,
}:

stdenv.mkDerivation {
	pname = "X";
	version = "1.0.0";
	src = ./;

	nativeBuildInputs = [ premake5 gcc gnumake ];
	buildInputs = [ nix ];

	makeFlags = [ "config=release_linux" ];

	meta = with lib; {
		description = "X";
		homepage = "X";
		license = licenses.gpl3;
		platforms = [ "x86_64-linux" ];
	};
}
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/300092
