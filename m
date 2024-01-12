From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [Backport #277620] nixos/pam: Add option for ssh-agent auth's trusted authorized_keys files
Date: Fri, 12 Jan 2024 18:19:47 +0000
Message-ID: <279641.rc1450787680@nixpkgs.nixlore.dev>
In-Reply-To: <279641.rc1445069391@nixpkgs.nixlore.dev>
References: <279641@nixpkgs.nixlore.dev> <279641.rc1445069391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279641#discussion_r1450787680
X-GitHub-Login: RaitoBezarius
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

@nbraud We never emit new warnings really after a release has been cut, after a release is cut, and we ask people to move to it, especially after EOL of the previous version, people have a bunch of things to fix. This process shall happen only once to stable users in the lifetime of a release.

The security issue you are mentioning here does seem important to solve, but, I fear it would create **warning fatigue** given that 23.05 → 23.11 was quite a thing. This warning should have been emitted much earlier, we are too late in the release process now.

I fear also that you are forgetting that most of our users will not be able to understand the warning you are emitting them and choosing what you call a 'safe config' cause a loss of functionality and a mismatch in expectations regarding user-set `~/.ssh/authorized_keys` not tracked by Nix, which can result in loss of access to their machines, which would arguably be worse.

It is unfortunate, but I don't think we can do better than bringing a possibility for people aware of it and concerned about it to fix it in 23.11, but I don't think we should emit a warning that people can potentially want to ignore. We will already measure the interest for it in unstable, and I already know that it will annoy me because I know that I am using something that you deem insecure, and I would like to keep using it on some of my systems which have different threat models.

If I have this opinion that the security contents can be discussed more, I think this is a controversial change and cannot fly like this without proper process, i.e. **unstable** first and **time**.
