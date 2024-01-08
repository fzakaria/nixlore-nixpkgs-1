From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [Backport #277620] nixos/pam: Add option for ssh-agent auth's trusted authorized_keys files
Date: Mon, 08 Jan 2024 19:31:11 +0000
Message-ID: <279641.rc1445235409@nixpkgs.nixlore.dev>
In-Reply-To: <279641.rc1445069391@nixpkgs.nixlore.dev>
References: <279641@nixpkgs.nixlore.dev> <279641.rc1445069391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279641#discussion_r1445235409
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

@mweinelt If the warning on insecure configs (such as `security.pam.enableSSHAgentAuth = true;`) is insufficient, what would be a better option from your perspective?

To be clear: this PR is not adding insecure behaviour in 23.11, it is adding a warning for a *pre-existing* issue (since at least 2017, see #31611) and an obvious way to define a secure configuration.
