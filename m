From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dictd: treat SIGTERM exit status as success
Date: Sat, 29 Jun 2024 11:45:57 +0000
Message-ID: <323020.c2198122758@nixpkgs.nixlore.dev>
In-Reply-To: <323020@nixpkgs.nixlore.dev>
References: <323020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323020#issuecomment-2198122758
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This seems a bit weird to me — I'd be surprised to learn programs would have special SIGTERM handling. What's special about dictd here that it needs this and other daemons don't?

There's nothing special about dictd. I think all daemons need to handle SIGTERM (and exit with 0), or systemd will mark them as failed when you stop them.
