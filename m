From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: add option enabledApps
Date: Sat, 19 Jul 2025 11:10:20 +0000
Message-ID: <413422.c3092284263@nixpkgs.nixlore.dev>
In-Reply-To: <413422@nixpkgs.nixlore.dev>
References: <413422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413422#issuecomment-3092284263
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would considder the apps that are enabled should not be count to the state but config

I agree that this is how it _should_ be done. Considering that this alters a flag in a database(!) which also manages the _state_ of the app and the only way to change it is by running a command, this is one of the corner-cases where you have something that looks like configuration, but is effectively state (I've written a thesis on this a few months ago :melting_face: ).

> I think the bash code is now quite clean

Don't get me wrong, I'm not even saying your code in this instance is bad per se. I happen to have strong reservations about adding more and more bash code in random places to cope with the fact that we have no good means of managing state (I have something cooking, but this may take me a little bit before I can publish it since it has far too many sharp egdes since entire problem is non-trivial unfortunately).

I've been especially burned by the ensureUsers et al. options from postgresql which caused major pain on multiple NixOS releases since I took over maintainership on this subsystem.

> if this has o chance of getting in, would a new option that let the user extend the setup script be accepted?

This is possible today already. Option A is to do

```nix
{ lib, ... }: {
  systemd.services.nextcloud-setup.script = lib.mkAfter ''
    # add your own code.
  '';
}
```

Alternatively, you could add a second unit that is also of type `oneshot` that executes after nextcloud-setup ran through. You may look at the nextcloud-notify_push module, that has this implemented already.

EDIT: Given there are two maintainers given a :-1: here now, I'd close this. @6543 this is only to reflect that state that this patch is not going to be accepted.

I'm Ok with continuing the discussion here though.
