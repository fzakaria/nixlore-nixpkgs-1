From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [Backport #277620] nixos/pam: Add option for ssh-agent auth's trusted authorized_keys files
Date: Sat, 13 Jan 2024 10:38:56 +0000
Message-ID: <279641.rc1451445437@nixpkgs.nixlore.dev>
In-Reply-To: <279641.rc1445069391@nixpkgs.nixlore.dev>
References: <279641@nixpkgs.nixlore.dev> <279641.rc1445069391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279641#discussion_r1451445437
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

> We never emit new warnings really after a release has been cut, after a release is cut, and we ask people to move to it

Ah, I see.  I guess the backport shouldn't use `mkRenamedOptionModule` either then, given that it would also trigger a warning.

> I fear also that you are forgetting that most of our users will not be able to understand the warning you are emitting them

That's quite possible, especially given how much time I've spent on PAM machinery (and ssh-agent auth) by now.
I'd be quite happy for people to suggest better wording there, and I'll look for something as well.

> a 'safe config' cause a loss of functionality and a mismatch in expectations regarding user-set `~/.ssh/authorized_keys` not tracked by Nix, which can result in loss of access to their machines, which would arguably be worse.

Yes, that's exactly why changing the default behaviour was a separate PR that won't be backported.

---

Regarding the question of threat model, I'd be quite interested to know what usecases involve trusting `~/.ssh/authorized_keys` for ssh-agent auth, and do not result in not-authenticating at all, but we should probably take that to #31611 (o.g. issue)
