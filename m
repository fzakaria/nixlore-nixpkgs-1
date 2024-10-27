From: "TheColorman" <TheColorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yafc-ce: init at 2.0.1
Date: Sun, 27 Oct 2024 12:06:13 +0000
Message-ID: <335230.c2439987484@nixpkgs.nixlore.dev>
In-Reply-To: <335230@nixpkgs.nixlore.dev>
References: <335230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335230#issuecomment-2439987484
X-GitHub-Login: TheColorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got curious why the x86-64 version didn't need a lua dependency, but the aarch64 version did. Turns out yafc-ce packages the liblua library files in the source repo. This includes Windows, Linux (x86-64 only) and Darwin, so I'll remove the dependency here (it would only have been used for Darwin builds, that already come prepackaged with the library file).

I'm curious whether we should be packaging the lua libraries ourselves for all cases for the sake of reproducibility though.
