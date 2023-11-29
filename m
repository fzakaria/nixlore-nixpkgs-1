From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/switch-to-configuration: remove explicit tmpfiles invocation
Date: Wed, 29 Nov 2023 19:42:26 +0000
Message-ID: <269983.c1832592460@nixpkgs.nixlore.dev>
In-Reply-To: <269983@nixpkgs.nixlore.dev>
References: <269983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269983#issuecomment-1832592460
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nikstur Yea, you cannot stop `sysinit.target`. From `systemd.service(5)`:

> The following dependencies are added unless DefaultDependencies=no is set:
> •   Service units will have dependencies of type Requires= and After= on sysinit.target

Stopping sysinit will stop literally all services that don't have `DefaultDependencies=no` :P So that's not an option.

Conceptually, `sysinit.target` is meant to encode *system initialization*, not reconfiguration. So it's truly designed for things that happen once, during bootup.

I wonder if the right approach would be a new target, say `nixos-reactivation.target`, with a similar unit hierarchy for things we need to reconfigure, like sysusers and tmpfiles. It would mean duplicating some units from sysinit (like sysusers and tmpfiles), but if we made them `RemainAfterExit=false`, then stc could simply do `systemctl start nixos-reactivation.target`.
