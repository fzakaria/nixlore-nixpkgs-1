From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] stevenblack-blocklist: add ipv6 support
Date: Tue, 21 Jan 2025 23:56:41 +0000
Message-ID: <374656.c2605981891@nixpkgs.nixlore.dev>
In-Reply-To: <374656@nixpkgs.nixlore.dev>
References: <374656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374656#issuecomment-2605981891
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> An additional set of benefits to doing it this way would be that we can still support the cfg.package changing. With your current PR, if I wanted to "pin" the package via setting networking.stevenblack.package = someOlderVersionOfTheDrv;, I would subsequently be unable to make use of the networking.stevenblack.enableIPv6 flag, since your current code prioritizes the package and will not attempt to override it. The alternative way I have suggested would still allow for this behaviour.

There is no `networking.stevenblack.enableIPv6` flag. You're thinking of my upstream PR. Since the mechanism for adding the hosts there is different, it makes sense to do it that way there.

This way, if you want to pin an older drv, you pin the ipv6 version of it. I'm hesitant to make the ipv6 version the default; it's a pretty major change. I also really dislike the `.override` pattern; I believe it should be reserved **only** for overriding dependencies, behavioral changes (like the builtin `mkDerivation` ones!) belong in `.overrideAttrs`. This is how I originally had it, but I got feedback that it didn't look particularly good and was less maintainable. Ergo, the second package.

> On a different note, I'm also thinking that maybe we can enable IPv6 by default, just to match networking.enableIPv6 also being default enabled. As adoption for IPv6 grows in the future, most people will probably expect it to just work without actively scouring the NixOS modules to enable every little flag. This would be a perfect choice for future compatibility, whilst still allowing the user to toggle it off should they want to save on closure size.

Again, there is no `networking.stevenblack.enableIPv6` flag. Right now, as this PR currently stands, if this were merged, the IPv6 rules would take effect for all IPv6-enabled systems unless they overrode the package to the non-ipv6 version. I'm hesitant to add an option that modifies the derivation, as I know from experience that this tends to create hidden build failures and other nasty non-easily reproducible stuff. Also, what if it was already pinned to an older package that didn't have that option? That would cause an eval error, making this a breaking change. I'd like to avoid that if possible.

> I'm not sure if these changes constitute adding a release-note, but if it's acceptable I think that should be added as well, just to note on the fact that enableIPv6 is an option now and that it's enabled by default, so that users are aware of such a change.

Again, there is no `networking.stevenblack.enableIPv6` flag. I think that mentioning that `networking.stevenblack` supports IPv6 now is a good idea, however.
