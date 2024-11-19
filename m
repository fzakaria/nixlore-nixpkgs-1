From: "arunoruto" <arunoruto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add a system service for ssh-tpm-agent
Date: Tue, 19 Nov 2024 14:05:49 +0000
Message-ID: <353096.c2485814799@nixpkgs.nixlore.dev>
In-Reply-To: <353096@nixpkgs.nixlore.dev>
References: <353096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/353096#issuecomment-2485814799
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This looks pretty cool, I'd be interested in reviewing a PR for a NixOS module for ssh-tpm-agent.

Awesome! I will see if I can make a PR in a few hours, when I am back home :)


> - It would be great to focus on one use case first, maybe first the common usecase where a user wants to use it as an ssh-agent for signing and logging in via ssh similar to `programs.ssh.startAgent`

Fair enough. We can then built upon the initial idea with further PRs and feedback. Would you strap off something from the example config above? Or do you just mean my point about altering the socket location?
 
> - Consider that `ssh-tpm-agent` has a pretty cool agent proxy feature, I'm not quite sure how to combine that with other agents like seahorse, ssh-agent and gnupg.

I have something like this in [my current config](https://github.com/arunoruto/flake/blob/2de409503b203d3aed63b7fb536f7da270ebf449/modules/nixos/security/tpm/ssh-tpm-agent.nix) implemented. I would also propose to include the `hostSocket` path if someone decides to place the socket somewhere else and the `userProxyPath`, so the proxy feature can be used!
