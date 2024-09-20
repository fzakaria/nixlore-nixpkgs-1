From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildDotnetModule buildInputs depend on dotnet runtime packages for every possible platform
Date: Fri, 20 Sep 2024 14:07:26 +0000
Message-ID: <337030.c2363826240@nixpkgs.nixlore.dev>
In-Reply-To: <337030@nixpkgs.nixlore.dev>
References: <337030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/337030#issuecomment-2363826240
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 2\. In order to simplify an implementation of option 1.2, we should change a format of deps.nix file and make it a plain list of attrsets instead of a function with what is essentially a manually unrolled map over a list of attrsets. With a list of attrsets we can use a simple groupBy pname to make a lookup dictionary.

This isn't central to the issue being discussed, but if such a refactor is done it should tie in with #325053 by either using a JSON deps file and `lib.importJSON`, or by using a structure that works well with nixfmt-rfc-style.
