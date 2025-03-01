From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/ssh: disable `authorizedKeysInHomedir` by default (v2)
Date: Sat, 01 Mar 2025 07:18:17 +0000
Message-ID: <350097.c2692032182@nixpkgs.nixlore.dev>
In-Reply-To: <350097@nixpkgs.nixlore.dev>
References: <350097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350097#issuecomment-2692032182
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> However, this is about a NixOS module, not the `openssh` package distributed in `nixpkgs`

I don't think that makes any difference here. The expectation in NixOS is that you use the package through the module and they are usually seen as a union used in tandem.

> so it makes sense to ask whether it's expected behaviour _from a configuration management system._ And indeed, many (if not most) configuration management systems will remove `authorized_keys` entries they do not manage. (by default)

They remove the keys from the files they manage. NixOS manages /etc/ssh by default and it is very expected that changes to there are undone (even through a reboot) but by default NixOS alone doesn't touch things in your home directory. You would need to add custom systemd unit for that or home-manager. If home-manager manages my authorized_keys file than I would expect changes done to it also to disappear.


> From that point of view, it is surprising for users that SSH's authorized keys are the union of declaratively and mutably managed entries

but that is the upstream documented and battle tested way of doing things. We would actively break OpenSSH default behavior here to which millions are used to because NixOS had a broken pam module in the past which is probably only used by a few hundred or thousand people at most.

> and that panned out for the few users I was able to ask.

IMO I would have the exact opposite. Most people I would ask I imagine that they would be very surprised why NixOS turns that default off by default and they would ask that question after they maybe locked themselves out of a machine.

----

Long post, this PR got reverted before. The justification that the PAM module allows privilege escalation through this is not enough and the issue is clearly in the PAM module. Also if I can write into the authoirzed_keys file then I can also write into .profile and drop a reverse shell for your there.

This PR has been in limbo for 3 months and I am going to close it now.

Maybe the hardening profile has a place for this setting because if we are going to change it, then this is going to be the place for it.
