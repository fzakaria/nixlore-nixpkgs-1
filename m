From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Remove .envrc
Date: Wed, 10 Sep 2025 12:10:37 +0000
Message-ID: <325793.c3274672264@nixpkgs.nixlore.dev>
In-Reply-To: <325793@nixpkgs.nixlore.dev>
References: <325793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325793#issuecomment-3274672264
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I see. Then some form of Git setup hook is the only thing that comes to mind. It's a shame (though understandable) that direnv changes the PWD before executing the envrc, that would make your desired behavior possible. It might even be an acceptable upstream feature request to introduce an `INVOCATION_DIR` that contains the path that triggered a particular direnv execution.

But, to be clear, I still disagree your workflow is more impacted than that of others who either don't want to use direnv at all or want their custom envrc file.
You still need to run `direnv allow` for every new worktree (unless you reuse a fixed set of worktree directories but I think it's fair to say we're straying further and further off the common path). Changing that to `cp/ln -s your/canonical/.envrc . && direnv allow` does seem like a reasonable ask.
