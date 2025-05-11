From: "provokateurin" <provokateurin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: automatically import system certificates
Date: Sun, 11 May 2025 16:10:47 +0000
Message-ID: <405873.rc2083563623@nixpkgs.nixlore.dev>
In-Reply-To: <405873.rc2083214337@nixpkgs.nixlore.dev>
References: <405873@nixpkgs.nixlore.dev> <405873.rc2083214337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405873#discussion_r2083563623
X-GitHub-Login: provokateurin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -1205,6 +1205,8 @@ in
>  
>                ${lib.getExe occ} upgrade
>  
> +              ${lib.getExe occ} security:certificates:import /etc/ssl/certs/ca-certificates.crt

> May I ask if this check is actually relevant for the NixOS use-case?

You probably missed it, but I also said that the integrity check is really not necessary for NixOS, so we agree on this :handshake:

> isn't this check only run on updates?

No, it's only on the admin overview and even if it's red it doesn't break the installation. It's really just a warning for admins, but I'd dislike that we have this error shown in the admin overview while everything is actually fine.

> I'm asking because we had patches in the past already

Uhm that's really odd... But it seems like the patch is gone now because it was reverted/fixed upstream?

> Wouldn't it be an option to deprecate this, but give people (multiple) majors to switch?

Absolutely, but such changes are usually not that well received ("Why change it if it works?") and also require dedication to actually move forward once the deprecated phase is over. I'd expect this to be multiple years and I'm not sure that someone will then actually make the change. Since we rather need something now than in a few years this is really not a viable option (although it is the correct one).

> AFAIU all the CA bundle creation happens at build-time, so we'll probably need to expose the modified bundle in ca.nix and do cfg.package.override { cacert = config.security.pki.finalBundle; } then (the Nextcloud rebuild is cheap and it shouldn't even rebuild unless you have customizations, so it's OK in this case IMHO).

That's exactly what I thought as well and I think that's the best solution if upstream isn't going to accept the proposed config option.

> patch the relevant code away in all majors we have (or patch in the correct CA bundle -- depending on what we'll agree on regarding the integrity check part)

:+1:

> I don't know your exact backport policy, so I can't say if this has a chance of being backported

Usually only fixes are backported to the currently maintained versions, but in theory I might be able to get this backported since it's a non-breaking change that isn't going to be noticable to anyone. It's mostly annoying to have features that only start working on a specific patch version in a major release, so I'd rather not do it to avoid confusion.

> Does that make sense?

Yes, I think we're pretty much on the same page here!

> Last but not least, thanks a lot for communicating this and also working on a solution. That's greatly appreciated! <3

:heart:
