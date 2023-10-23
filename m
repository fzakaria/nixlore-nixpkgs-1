From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Forgejo: Can't use SECRET_URIs
Date: Mon, 23 Oct 2023 17:17:31 +0000
Message-ID: <262802.c1775656424@nixpkgs.nixlore.dev>
In-Reply-To: <262802@nixpkgs.nixlore.dev>
References: <262802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/262802#issuecomment-1775656424
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This seems to be a problem, since the Nix store will never be writeable, right?

It won't be, and cases like this are the exact reason for that. Better to break than to get back into the quagmire.

Last time this broke, we made it so that the app.ini is generated with everything, so that gitea wouldn't try to add to it. This worked, but is brittle. Again, if that quote is true and we should be expecting forgejo to write to app.ini, then it would be better to find a solution, where e.g. `ExecStartPre` copies over a pristine version before each run.

Keep in mind though, that all of these issues were about gitea, where forgejo is its own product, that will likely become more independent in the future.

So what I would do is to hop over on https://matrix.to/#/#forgejo:matrix.org and see what the forgejo community has to say on that issue.

But unless this turns out to be a priority (which I wouldn't expect, TBH), it's probably best IMO to do the stateful thing, for now. Thoughts @emilylange?
