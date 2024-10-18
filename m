From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/ssh: disable `authorizedKeysInHomedir` by default
Date: Fri, 18 Oct 2024 22:28:55 +0000
Message-ID: <309025.c2423324285@nixpkgs.nixlore.dev>
In-Reply-To: <309025@nixpkgs.nixlore.dev>
References: <309025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309025#issuecomment-2423324285
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think we should merge this after CI clears

No, we should absolutely not.

I don't think most users, including me for the longest time, know to properly debug ssh authentication and would know how to come from a failed authentication that they must turn on this option to restore the default behavior. To quote the ssh man page of sshd:

``` 
  AUTHORIZED_KEYS FILE FORMAT
         AuthorizedKeysFile  specifies the files containing public keys for public key authentication; if this option is not specified, the default is ~/.ssh/authorized_keys and ~/.ssh/autho‐
         rized_keys2.  Each line of the file contains one key (empty lines and lines starting with a `#' are ignored as comments).   Public  keys  consist  of  the  following  space-
         separated
``` 

We are also close to a new release and this is a bigger change which will inadvertently break existing workflows for new machines and foremost breaks assumptions from many people how ssh works.

> By request of maintainer, and would prevent future issues similar to https://github.com/NixOS/nixpkgs/issues/31611

First of all the root cause of the mentioned security issue is the ``security.pam.sshAgentAuth`` options group, not in openssh. IMO we should rather add more warnings like https://github.com/NixOS/nixpkgs/commit/9ed1423dcf61aa33e0192dd396b216cd02bd505c and restrict that pam option more than limiting openssh by default.

Also ssh-agent is known to be a mine field and needs to be used carefully, especially with options like agent-forwarding which are known to be very security critical. 

Also the maintainer of the security.pam.sshAgentAuth options at most asked for this, not ssh. There are probably more modules which utilize ssh for some sort of authentication (how about gitolite or so?) and those modules should rather restrict and warn about insecurities than by default breaking ssh.
