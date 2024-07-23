From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't access plain text/HTML email body composers in Evolution
Date: Tue, 23 Jul 2024 13:16:08 +0000
Message-ID: <291094.c2245227878@nixpkgs.nixlore.dev>
In-Reply-To: <291094@nixpkgs.nixlore.dev>
References: <291094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/291094#issuecomment-2245227878
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not really, I usually just manually disable the ones that take too long as I go.

Is there a convenient way to do that in bulk? I'm not aware of any CLI tools to modify the Nix AST, and `sed` seems like asking for trouble.

> You can also use nix-bisect to make it skip mass rebuilds.

How do I make it skip mass rebuilds? Presumably every Evolution build will require mass rebuilds; the dependency tree is presumably *massive.* There's no simple `extra-bisect run` command I can set up to do this non-interactively, because I have to verify that the text field can be interacted with.

The main issue now is that most builds are either failing because of test timeouts or making the machine unusable for hours, spending all of my 32 GB of RAM. Hopefully nix-bisect can help with that…
