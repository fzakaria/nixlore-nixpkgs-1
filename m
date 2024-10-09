From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/redmine: Allow importing repositories at startup
Date: Wed, 09 Oct 2024 23:26:20 +0000
Message-ID: <347302.c2403613529@nixpkgs.nixlore.dev>
In-Reply-To: <347302@nixpkgs.nixlore.dev>
References: <347302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347302#issuecomment-2403613529
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> that would still be subject to the timeout limits

The timeout is coming from systemd. If the import stuff is separated into it's own script, say `redmine-import-repos`, that the user needs to run from the shell, then there are no timeouts. Then users also can decide if they want a systemd service for that on their own.

> i am not sure but would moving the prestart stuff into it's own (oneshot) service be a good idea at this point?

I think that wouldn't make much difference. The part causing the timeout is just moved to a different service, but it still needs to be configured as infinite.
