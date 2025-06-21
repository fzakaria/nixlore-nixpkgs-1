From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos: Add meta.tests
Date: Sat, 21 Jun 2025 12:13:14 +0000
Message-ID: <413892.c2993550153@nixpkgs.nixlore.dev>
In-Reply-To: <413892@nixpkgs.nixlore.dev>
References: <413892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413892#issuecomment-2993550153
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> evaluation overhead when importing the module.

Non-zero but cheap. We're not actually instantiating the tests, and the test framework's use of `lazyDerivation` makes sure of that.



> Apart from that, I'm wondering how exactly it would look like if we used this to test the minimal modules list.

Currently, you'd might add a `_minimal` test to `all-tests.nix` and refer to that.

This also reminds me that the "plain set of test files" approach does not handle which test entrypoint is to be used. It's also not obvious to me how you'd construct a test matrix except adding a bunch of boilerplate files.

> Essentially we would want to test if each module individually evaluates successfully against the minimal list of modules. I guess, we probably don't want to modify each individual file to add this generic test to `meta`.

Making this explicit is a good thing. It shows which modules are tested and maintained in a modular way, and which ones are still part of the module soup.
