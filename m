From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/userborn: starts to late for systemd-oomd
Date: Mon, 17 Mar 2025 06:00:02 +0000
Message-ID: <383179.c2728256028@nixpkgs.nixlore.dev>
In-Reply-To: <383179@nixpkgs.nixlore.dev>
References: <383179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/383179#issuecomment-2728256028
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In case I understood some eval errors (while I was trying to figure out if I can setupsysusers) correct sysusers isn't meant to setup regular users. 

https://github.com/NixOS/nixpkgs/blob/a2a66180ba7717b24f5d595e4c0f88e94b698129/nixos/modules/system/boot/systemd/sysusers.nix#L93


That *could* be a reason that no one upstream complains (as the regular users already exist due to other reasons), if I remember my fix tries correctly it was already just complaining about my normal user slice to fail (I would have to dig deeper here in case it's requested)

I mean yeah the service restarts, to I found it very unpleasant that I have services that fail on start and just randomly start work again after some time.

Edit: nvm, the use that was missing was the systemd-oom user, and that is a system users.
