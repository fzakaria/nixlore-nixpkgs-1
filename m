From: "FaustXVI" <FaustXVI@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No copy closure with --target-host and --use-remote-sudo
Date: Wed, 04 Feb 2026 15:50:15 +0000
Message-ID: <299996.c3848244292@nixpkgs.nixlore.dev>
In-Reply-To: <299996@nixpkgs.nixlore.dev>
References: <299996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299996#issuecomment-3848244292
X-GitHub-Login: FaustXVI
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello,

We encountered this issue while trying to deploy via a reverse ssh tunneling. We reproduced the issue in a test and documented here : https://github.com/FaustXVI/nix-copy-closure-reverse-ssh-issue

I add it here because it's not "just" about deploying in a local vm but truly deploying on another machine.
I am afraid that the assumption that localhost as a target == the current machine is wrong in a ssh context and that is at the base of the optimization of the "fake ssh" pin-pointed by @shlevy .

Does anybody has an explanation of why this optimization is here ? Is it a smart way to handle local and remote deployments with the same code ?
