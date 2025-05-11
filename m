From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: automatically import system certificates
Date: Sun, 11 May 2025 15:54:58 +0000
Message-ID: <405873.rc2083560633@nixpkgs.nixlore.dev>
In-Reply-To: <405873.rc2083214337@nixpkgs.nixlore.dev>
References: <405873@nixpkgs.nixlore.dev> <405873.rc2083214337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405873#discussion_r2083560633
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -1205,6 +1205,8 @@ in
>  
>                ${lib.getExe occ} upgrade
>  
> +              ${lib.getExe occ} security:certificates:import /etc/ssl/certs/ca-certificates.crt

> but unfortunately patching Nextcloud will be a pain due to the builtin integrity check which will start to complain about the changes

May I ask if this check is actually relevant for the NixOS use-case?
AFAIU these kinds of checks (matomo also has it) are for use-cases where you have e.g. an rsync or FTP based deployment and there's a risk that some files don't get removed. Additionally, the store is read-only, so I'd be surprised if we'd run into bugs where the code gets modified by accident. Also (I hope I'm not misremembering), isn't this check only run on updates?

I'm asking because we had patches in the past already (e.g. 958914fab2e9754b8e17147457515f73a7d8c287).

> this system exists and removing it will be an annoying breaking change, so upstream is very unlikely to accept such a change

Wouldn't it be an option to deprecate this, but give people (multiple) majors to switch?
Like, I do get that this would be a pain some older installations (though I'm wondering how many, this seems to require a more involved setup with an S3 using an internal CA?) and I think given your comment we both agree that CAs shouldn't be managed by an application unless there's a very good reason (and so far I fail to see it).

Anyways,

> It works just fine, but as expected the integrity check failed and this still wouldn't allow adding custom certificates, just the "normal" system certificates.

This is the approach I'd go for if we don't get said config option upstream and removing the custom CA stuff ourselves turns out to be too expensive. With a small remark though: as you already mentioned, people may have a modified CA bundle. AFAIU all the CA bundle creation happens at build-time, so we'll probably need to expose the modified bundle in ca.nix and do `cfg.package.override { cacert = config.security.pki.finalBundle; }` then (the Nextcloud rebuild is cheap and it shouldn't even rebuild unless you have customizations, so it's OK in this case IMHO).

So, maybe a suggestion would be to
* patch the relevant code away in all majors we have (or patch in the correct CA bundle -- depending on what we'll agree on regarding the integrity check part)
* hope that this will make it into v32 (I don't know your exact backport policy, so I can't say if this has a chance of being backported), so we may be able to remove the patching when v31 gets out of support.

Does that make sense?

> I wrote some code to add an option for this, let's see if it will be accepted: nextcloud/server#52749

Last but not least, thanks a lot for communicating this and also working on a solution. That's greatly appreciated! <3
