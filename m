From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking Issue] Sunset scripted initrd and scripted networking
Date: Thu, 25 Jun 2026 20:04:54 +0000
Message-ID: <287308.c4803696828@nixpkgs.nixlore.dev>
In-Reply-To: <287308@nixpkgs.nixlore.dev>
References: <287308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/287308#issuecomment-4803696828
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  Introduce networking.backend as a proper option

That sounds like we'll continue maintaining an abstraction going forward. I'm reluctant to accept that as a good idea. The better approach imo is that people use the direct configuration facilities of their network managment tool (ifstate, networkd, networkmanager), so they get the full expressiveness, and we get a low maintenance burden.

Is the only reason here to provide a migration path for existing users of the `networking.interfaces` options?

>  Make interface renaming a supported option via networking.interfaces.<foo>.permanentMacAddress and provide scripted-networking and systemd-networkd integration.

I think this can be achieved through both ifstate and networkd, but who wants to maintain parity for networkmanager for example? After all networkmanager is very capable and iirc the default on RHEL.

> > Are there still plans to remove scripted networking?

> At least the backend.

I think my opinion might have changed a bit in the last year. 🤔
