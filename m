From: "xeals" <xeals@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `pkgs.formats.hocon` emits `include` statements without a new-line
Date: Mon, 09 Jun 2025 13:51:15 +0000
Message-ID: <329448.c2955859707@nixpkgs.nixlore.dev>
In-Reply-To: <329448@nixpkgs.nixlore.dev>
References: <329448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/329448#issuecomment-2955859707
X-GitHub-Login: xeals
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran into this issue today. AFAICT the authoritative document is at [lightbend/config](https://github.com/lightbend/config/blob/main/HOCON.md), and this is what that has to say:

> Together, the unquoted include and the resource name substitute for an object field syntactically, and are separated from the following object fields or includes by the usual comma (and as usual the comma may be omitted if there's a newline).
> ...
> There can be any amount of whitespace, including newlines, between the unquoted include and the resource name. For url() etc., whitespace is allowed inside the parentheses () (outside of the quotes).

For all parsing intents, the `include` statement should be treated like any other top-level key; it's separated from the next by a comma or a new line. Experimenting with the Java parser from the same group supports this idea.

Similarly the `type = "classpath"` generator seems completely broken and the validator fails to parse it.
