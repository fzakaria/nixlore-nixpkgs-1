From: "provokateurin" <provokateurin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: automatically import system certificates
Date: Sun, 11 May 2025 10:58:53 +0000
Message-ID: <405873.rc2083486708@nixpkgs.nixlore.dev>
In-Reply-To: <405873.rc2083214337@nixpkgs.nixlore.dev>
References: <405873@nixpkgs.nixlore.dev> <405873.rc2083214337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405873#discussion_r2083486708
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

So I asked some colleagues and this is the information I was able to gather:

 The feature was introduced in https://github.com/owncloud/core/pull/10420 and used to be there in order for users to provide their own certificates for external storages. Nowadays this functionality seems to be lost as it doesn't exist anywhere in the frontend nor the backend, so it only manages Nextcloud wide certificates.
I don't think there are strict reasons why it has to be that way, but unfortunately this system exists and removing it will be an annoying breaking change, so upstream is very unlikely to accept such a change.

> I'm starting to consider patching this out

I was thinking about that as well and it should be viable to write and maintain such a patch, but unfortunately patching Nextcloud will be a pain due to the builtin integrity check which will start to complain about the changes. We can probably work around this by disabling the integrity check with another patch or go with https://github.com/NixOS/nixpkgs/pull/354035 where we should be able to apply patches and still pass the integrity check. In the context of NixOS it should be fine to also remove the integrity check, since the nix store already has its own integrity check.

A simpler way that also retains the feature would be to replace https://github.com/nextcloud/server/blob/master/resources/config/ca-bundle.crt during the build process, but that would mean everyone who has custom certificates will rebuild the Nextcloud package. The problem with the integrity check would remain though.

> I don't want to wait for a Nextcloud release (and Nextcloud shouldn't have to do releases) just to get rid of [honest Ahmed's CA in time](https://bugzilla.mozilla.org/show_bug.cgi?id=647959)

This was also an argument I brought up, since it allows admins to react much quicker to untrusted certificates and doesn't require updating Nextcloud.
