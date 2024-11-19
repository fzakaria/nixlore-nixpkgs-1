From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add a system service for ssh-tpm-agent
Date: Tue, 19 Nov 2024 18:37:36 +0000
Message-ID: <353096.c2486467376@nixpkgs.nixlore.dev>
In-Reply-To: <353096@nixpkgs.nixlore.dev>
References: <353096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/353096#issuecomment-2486467376
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We can then built upon the initial idea with further PRs and feedback. Would you strap off something from the example config above? Or do you just mean my point about altering the socket location?

Your config is likely a good starting point. I also think we should alter the socket location, maybe via SSH_AUTH_SOCK in a systemd user unit, so we're not dependent on patching or upstream changes.

It would also be great to have some NixOS tests for this as well. The test VMs can run a vTPM, so would be great to use those.

> I would also propose to include the `hostSocket` path if someone decides to place the socket somewhere else and the `userProxyPath`, so the proxy feature can be used!

Sounds good to me.
