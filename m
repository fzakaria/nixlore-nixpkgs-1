From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ocamlPackages: fix eval and let ci check that it still evals
Date: Tue, 19 Aug 2025 13:47:35 +0000
Message-ID: <406555.c3200844593@nixpkgs.nixlore.dev>
In-Reply-To: <406555@nixpkgs.nixlore.dev>
References: <406555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406555#issuecomment-3200844593
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, we don't really have a good way of signaling this failure case. I think of the available options `broken` seems like the best match.

I think the "proper" way to do this would be to:
- without aliases: Just not expose these packages in the sets when they are not supported at all.
- with aliases: throw as currently.

The problem is that the "without aliases" case is not easily solved, because attributes would also need to be removed when any of their (transitive) dependencies are not supported on that version. So this would require significantly more code to implement, where the `meta.available` infrastructure already provides this.
