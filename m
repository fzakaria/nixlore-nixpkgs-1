From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/ssh: disable `authorizedKeysInHomedir` by default (v2)
Date: Mon, 30 Dec 2024 20:31:30 +0000
Message-ID: <350097.c2565890684@nixpkgs.nixlore.dev>
In-Reply-To: <350097@nixpkgs.nixlore.dev>
References: <350097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350097#issuecomment-2565890684
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the slow reply, @ElvishJerricco, I've been... kind of exhausted by the overall response to this proposal.

> I would be very against this being merged unless I'm wrong that users can broadly expect `%h/.ssh/authorized_keys` to work by default across the vast majority of distros.

You are likely right that distros mostly allow `~/.ssh/authorized_keys` by default.

However, this is about a NixOS module, not the `openssh` package distributed in `nixpkgs`, so it makes sense to ask whether it's expected behaviour *from a configuration management system.*  And indeed, many (if not most) configuration management systems will remove `authorized_keys` entries they do not manage. (by default)

From that point of view, it is surprising for users that SSH's authorized keys are the *union of* declaratively and mutably managed entries, and that panned out for the few users I was able to ask.  Of course, we could poll the user base, though I quite-honestly do not have the skillset to do so in such a way as not to introduce systematic bias.
