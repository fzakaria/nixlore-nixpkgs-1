From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lowdown: add flag to disable the Darwin sandbox
Date: Sun, 06 Oct 2024 22:52:20 +0000
Message-ID: <346945.c2395615932@nixpkgs.nixlore.dev>
In-Reply-To: <346945@nixpkgs.nixlore.dev>
References: <346945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346945#issuecomment-2395615932
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That’s not true; it doesn’t complain about `callPackage ../by-name/ab/abcd { … }`, which is still perfectly valid, and has different semantics in the presence of overlays. The tool just isn’t smart enough to tell that the path to the package expression is an existing one in this case.

It might be reasonable to use `.override` here anyway, but it’s not a genuine violation of the `by-name` ratchet checks.
