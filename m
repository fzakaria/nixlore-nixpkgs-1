From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Set pname, version and name correctly in buildFHSEnvBubblewrap
Date: Mon, 30 Oct 2023 09:24:47 +0000
Message-ID: <262506.c1784793187@nixpkgs.nixlore.dev>
In-Reply-To: <262506@nixpkgs.nixlore.dev>
References: <262506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262506#issuecomment-1784793187
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is this some sort of common sense / common practice in the Nix world, or has this been stated clearly in the documentation for `buildFHSEnvBubblewrap`?

No idea actually. `name` is sort of deprecated anyways. Using it for exceptional packages that don't have a fixed version (such as our Steam package) is the first sensible use where I've come across.

> I have assumed that even if one choose to use `pname` they can still legally omit `version` (so `name` is not special in this aspect), since there is no assertion against that.

I just tried that on the `hello` package but nix will fail to eval because it apparently won't construct a name if pname and version aren't both present, so no name is given to a drv.

Again, if you have separate pname and version anyways, just use those args directly. If you didn't have those separately for some reason (can't really think of one?) you could still always separate them at call-site using `getName`/`getVersion`.

> 1. document clearly which kind of argument combinations we accept, and maybe raise an error if the arguments are invalid.

👍

> 2\. ensure the API is "robust" enough in various situations, e. g. the `name` argument can contain a version string or not.

Not a fan of overly defensive programming. The simpler solution is to just clearly declare what we expect and have the user deal with the breakage if they choose to not follow our requirements.
