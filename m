From: "guitargeek" <guitargeek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.root: add Python package for root
Date: Sun, 22 Jun 2025 12:42:50 +0000
Message-ID: <418688.c2994194720@nixpkgs.nixlore.dev>
In-Reply-To: <418688@nixpkgs.nixlore.dev>
References: <418688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418688#issuecomment-2994194720
X-GitHub-Login: guitargeek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Did they cover the interface that loads the user-defind C++ program, such as gSystem.Load() and gInterpreter.ProcessLine?

No, the import checks only make sure that C++ namespaces from ROOT can be seen (which should imply that other things like classes work too).

But it's a good idea to also check that the interpreter works with C++ user code! I have added checks for `gInterpreter.Load()` and `gInterpreter.Declare()`.
