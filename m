From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/ssh: disable `authorizedKeysInHomedir` by default
Date: Mon, 03 Jun 2024 11:39:50 +0000
Message-ID: <309025.c2144976484@nixpkgs.nixlore.dev>
In-Reply-To: <309025@nixpkgs.nixlore.dev>
References: <309025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309025#issuecomment-2144976484
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * the option was introduced because the current behaviour is a root cause for security issues like [pam_ssh_agent_auth allowing users to define own ssh pubkey #31611](https://github.com/NixOS/nixpkgs/issues/31611) ;

This is only true in combination with ``security.pam.sshAgentAuth.enable`` which is not by default true. The correct change here, is to inform users that having ``security.pam.sshAgentAuth.enable`` **and** ``services.openssh.authorizedKeysInHomedir`` in combination enabled is a security risk, authorizedKeysInHomedir alone is that not.

You need to be in generally careful when using the ssh agent. For example activating agent forwarding is also very risky and I think the root cause of those issues is not ssh, but the ssh-agent.

I think it would be even more true to say, that sudo's complexity and plugin structure which allows PAM authentication like this, is more to blame for this, than ssh allowing users to define new ssh keys on their own to be able to log into their accounts.

> * the SSH maintainer requested for the default to be changed when I introduced the option ;

The problem with ssh is, that it is a service which is used by probably almost everyone and so the blast radius is gigantic, so some more feedback from the community is required.

> * I already pushed the change of default value back to avoid breaking things in 24.05 ;

that's good

> Id prefer if the default is changed to `null` which triggers the warning. The user must explicitly set it to `true` or `false` to silence the warning.

Since almost everyone is using ssh, I do not think that is a good solution.

---

Also as I just learned, changing the default value breaks at least one service, gitea. #316851

And since we would change upstream defaults, which I don't think any other distro does, probably anything that uses ssh has a good potential to break.
