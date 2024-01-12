From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/bupstash: init module
Date: Fri, 12 Jan 2024 17:42:43 +0000
Message-ID: <276866.r1818577352@nixpkgs.nixlore.dev>
In-Reply-To: <276866@nixpkgs.nixlore.dev>
References: <276866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276866#pullrequestreview-1818577352
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Okay, I skimmed the PR, and there are a bunch of things that bug me.

For one the module should likely adopt the lingo of the upstream project, where possible, to allow easier mapping between the man pages and the interface we provide.

Secondly, I'm not a fan of the whole scripting approach to execution. The put job should only execute exactly one `ExecStart=` command, and that is `bupstash put`. Preconditions that are required for a declarative setup to work need to go into `ExecStartPre=` instead.

Thirdly, we require a NixOS test, to make sure this keep working. This can be delayed until we are sure about the interface design.

Finally, I was looking into bupstash as a backup tool as well and came up with the following module mock-up a year or so ago, that could provide some inspiration:

https://gist.github.com/mweinelt/608a5b7d29a9f6c41d4ff71cc472c214

I also asked @piegamesde to participate in reviewing this PR, because more eyes are important on a module, that many people could potentially rely on.

You can and should expect multiple rounds of reviews on a piece like this.
