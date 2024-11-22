From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pyobjc-core: init at 10.3.1
Date: Fri, 22 Nov 2024 17:48:55 +0000
Message-ID: <358063.c2494418084@nixpkgs.nixlore.dev>
In-Reply-To: <358063@nixpkgs.nixlore.dev>
References: <358063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358063#issuecomment-2494418084
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> pytest can often run unittest tests, I think. Have you tried `pytestCheckHook`?

Just to expand why pytest isn't working, its [documentation about unittest](https://docs.pytest.org/en/stable/how-to/unittest.html) says:

> Up to this point pytest does not have support for the following features:
> [load_tests protocol](https://docs.python.org/3/library/unittest.html#load-tests-protocol);

Guess what pyobjc is using?

EDIT: I was wrong. It wasn't using load_tests, but it was overriding unittest internals in a way that pytest couldn't handle.
