From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/ssh: disable `authorizedKeysInHomedir` by default
Date: Fri, 18 Oct 2024 22:42:16 +0000
Message-ID: <309025.c2423334460@nixpkgs.nixlore.dev>
In-Reply-To: <309025@nixpkgs.nixlore.dev>
References: <309025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309025#issuecomment-2423334460
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We are also close to a new release

I do not see how time-to-release is relevant here, since extant systems won't be affected unless they explicitely set `stateVersion` to `24.11` already, in which case they explicitely opted into new breaking changes.

The use of `stateVersion` had been discussed above, at length.

> I don't think most users, including me for the longest time, know to properly debug ssh authentication and would know how to come from a failed authentication that they must turn on this option to restore the default behavior. [...]
> this is a bigger change which will inadvertently break existing workflows for new machines

There's now a warning included, which will trigger if no authorized key was specified in the configuration, and no other authentication mechanism is allowed.  So this isn't reliant on users knowing to debug authentication issues, but on them reading the warning emitted when their config is evaluated.

> > By request of maintainer, and would prevent future issues similar to https://github.com/NixOS/nixpkgs/issues/31611
>
> First of all the root cause of the mentioned security issue is the security.pam.sshAgentAuth options group, not in openssh. IMO we should rather add more warnings like https://github.com/NixOS/nixpkgs/commit/9ed1423dcf61aa33e0192dd396b216cd02bd505c and restrict that pam option more than limiting openssh by default.
>
> Also ssh-agent is known to be a mine field and needs to be used carefully, especially with options like agent-forwarding which are known to be very security critical.

I've explained that once or twice before, but since that apparently wasn't read: yes, the last exploitable issue this caused only occured in conjunction with the ssh-agent-auth PAM module; I'm aware of the warning and option you mentioned, since I'm the one who added them in order to make it possible (and mostly-straightforward) for users of that PAM module to have a secure configuration.

However, you are missing the point: this is not about fixing last year's vulnerability (which I already addressed, as explained above) but about preventing this general class of issue from reoccuring:
- there are other pieces of software than this specific PAM module, which also rely on SSH keys for authentication;
- many NixOS users do not realise that `~/.ssh/authorized_keys` can be used even if they defined the authorizedKeys in the declarative config:
  - as @dasJ's original request stated, this is contrary to common use in NixOS modules: as-is, declarative config and mutable state are effectively being mixed at runtime, and
  - this is also surprising behaviour for users accustomed to other configuration management systems (such as Ansible, Chef, Puppet, etc.) since those typically remove unexpected/unmanaged `authorized_keys` entries.

> Also the maintainer of the security.pam.sshAgentAuth options at most asked for this, not ssh.

Incorrect: this was [requested] by @dasJ, who is a maintainer of OpenSSH in nixpkgs.

You've been repeatedly communicating your views about this with great enthusiasm and assertiveness, and I believe I wouldn't be the only one who would be a lot more appreciative if you first got the facts right, and communicated perceived issues in the month(s) before rather than wait until the last second prior to merge.

[requested]: https://github.com/NixOS/nixpkgs/pull/279894#discussion_r1446673452
