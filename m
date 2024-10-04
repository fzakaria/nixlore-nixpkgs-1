From: "tani" <tani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: acl2
Date: Fri, 04 Oct 2024 11:24:29 +0000
Message-ID: <346392.c2393481185@nixpkgs.nixlore.dev>
In-Reply-To: <346392@nixpkgs.nixlore.dev>
References: <346392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346392#issuecomment-2393481185
X-GitHub-Login: tani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would like to ask the maintainers as I mentioned the above.

---

I argue that this should be fixed within nixpkgs.

First, your point seems to be that "the test failure is not the responsibility of nixpkgs, and it should be reported upstream," correct? For those unfamiliar with using ACL2, let me clarify that the error mentioned above is not related to a "test." I assume you inferred it was a test due to the name "certify," but this is not a test. It is not the kind of test you are referring to. The issue occurs during the signature phase of the books (which are the standard libraries in ACL2 terminology). This indicates that the libraries cannot be loaded. Furthermore, since the build is failing, it cannot even be installed.

As proof that this is about the use of the standard libraries and not tests, note that nixpkgs also includes a package called `acl2-minimal` which disables the libraries. This is not a matter of testing, but rather whether or not the libraries are included.

Additionally, your argument about improper build options is not a valid counterpoint. Upstream has explicitly stated that `all` is not necessary for common use cases. They have announced that `basic` is the standard installation method. Blaming the developer for a failed build caused by using settings that go against their intent seems unreasonable, doesn’t it?

Let’s also take a look at how other package managers handle the build:
- Homebrew - In the project root, `make USE_QUICKLISP=0 all basic` has the same effect as running `make basic` in the books directory.

In other words, it is failing due to non-standard build options that differ from those used by other package managers. Does `nix run nixpkgs#acl2` work in your environment? If not, that should be fixed. And if it works using the developer’s recommended standard method, it would be best to follow that. If it works in your environment, please let me know how you did it.
