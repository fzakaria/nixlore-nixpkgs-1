From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [Backport #277620] nixos/pam: Add option for ssh-agent auth's trusted authorized_keys files
Date: Fri, 12 Jan 2024 15:28:04 +0000
Message-ID: <279641.rc1450604229@nixpkgs.nixlore.dev>
In-Reply-To: <279641.rc1445069391@nixpkgs.nixlore.dev>
References: <279641@nixpkgs.nixlore.dev> <279641.rc1445069391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279641#discussion_r1450604229
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2311.section.md b/nixos/doc/manual/release-notes/rl-2311.section.md
> @@ -1107,6 +1107,10 @@ Make sure to also check the many updates in the [Nixpkgs library](#sec-release-2
>    includes options for the built-in rate limiter, bot protection and
>    automatically configuring a local Redis server.
>  
> + `security.pam.enableSSHAgentAuth` was renamed to `security.pam.sshAgentAuth.enable` and an `authorizedKeysFiles`
> +  option was added, to control which `authorized_keys` files are trusted.  It defaults to the previous behaviour,
> +  **which is insecure**: see [#31611](https://github.com/NixOS/nixpkgs/issues/31611).

> I'm not convinced to another round of warning fatigue for everyone regarding this problem, I'm not sure most users can meaningfully mitigate this.

What do you mean?

1. In most cases, a safe config is possible by setting:
  - `users.users.<name>.openssh.authorizedKeys` (i.e. nix-managed authorized keys)
  - `security.pam.sshAgentAuth.authorizedKeysFiles = [ "/etc/ssh/authorized_keys.d/%u" ];`
    (as #277626 will do by default)
2. The warning triggers on configs which are definitely insecure, so users shouldn't be getting warning fatigue from false positives.

To be clear, I can remove the warning if necessary, I'm just trying to understand why.
