From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/systemd-confinement: support ProtectSystem=/DynamicUser=
Date: Sat, 24 Feb 2024 03:14:47 +0000
Message-ID: <289593.rc1501328533@nixpkgs.nixlore.dev>
In-Reply-To: <289593.rc1500189510@nixpkgs.nixlore.dev>
References: <289593@nixpkgs.nixlore.dev> <289593.rc1500189510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289593#discussion_r1501328533
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/systemd-confinement.nix b/nixos/tests/systemd-confinement.nix
> @@ -80,6 +86,77 @@ import ./make-test-python.nix {
> [...]
> +          /run
> +          /run/systemd
> +          /run/systemd/incoming
> +          /sys
> +          /tmp
> +          /usr
> +          /var
> +          /var/tmp

Hmm, I'm also of the opinion that chroot-only shouldn't have any writable directory by default.

OTOH, adding tmp paths to InaccessiblePaths without a way to unset it is a bit annoying -- that can be overridden with mkForce on the service's InaccessiblePaths but it's not practical to just remove a single element... Which leaves the hard part of "how".

Thinking out loud:
 - plain new option; I don't really like that as it increases the confinement API which is hard to grasp enough as it is
 - adding new modes e.g. chroot-only/apivfs/tmp; I'm not sure about that either (would it base off apivfs or chroot-only? and it's not really logical)
 - we could look if the user explicitly set ServiceConfig.PrivateTmp and add /tmp+/var/tmp to inaccesiblepaths if and only if PrivateTmp isn't true:
    - That basically overrides the default that DynamicUser implies PrivateTmp, but the rationale in the man page is that it doesn't want the service to leave files behind, which is still respected
    - A user that wants either tmp directory can explicitly request privatetmp and eventually mask the other path if they want to
    - Downside is that it's not as obvious/discoverable as a brand new option
 - Open an issue @ systemd upstream to make PrivateTmp not create the directories if they don't exist
   - That's probably the cleanest way forward: A user can somehow create the directories if they want them
   - OTOH I think it'll be a tough sell to systemd devs, and will take time to be available for us.

I'm honestly not sure what's best here... Kludging over ServiceConfig.PrivateTmp is probably a good compromise even if it's a bit ugly?
