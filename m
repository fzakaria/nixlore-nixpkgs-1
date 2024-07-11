From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/macos-builder.nix: Explain why and how to keep it stateless
Date: Thu, 11 Jul 2024 21:29:41 +0000
Message-ID: <325674.c2223970861@nixpkgs.nixlore.dev>
In-Reply-To: <325674@nixpkgs.nixlore.dev>
References: <325674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325674#issuecomment-2223970861
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > but _why_?
> 
> Dealing with state is a liability. `stateVersion` makes users deal with more state.

I'm not arguing that *users* should be the one dealing with `stateVersion` here.  Since `macos-builder` is not meant to be further modified, `stateVersion` could just as well be set in there.

Then, its maintainers can either set it to `lib.versions.majorMinor lib.version` if they prefer to deal with changes as they come in, or manually update `stateVersion` when convenient for them; in the latter case, one can even use [`nix-diff`] or equivalent to see what changes with `stateVersion`.

This seems a lot more sensible to me than expecting all NixOS module maintainers to perform “drive-by maintainance” of a profile they have no knowledge of.

[`nix-diff`]: https://github.com/Gabriella439/nix-diff

> > More generally, I'm having trouble following the logic in making NixOS module maintainers make compatibility decisions about the macos-builder appliance.
> 
> It's not actually all that macOS-specific, and it could easily be ported to, say, NixBSD, or even to NixOS itself, as a more robust/pure alternative to binfmt qemu-user emulation.

Sure, but the point still holds that it's expecting NixOS module maintainers to have detailed knowledge of this appliance, and to update it whenever they make a breaking change in a module that the appliance happens to use.  We have a mechanism for handling breaking changes, it's `stateVersion`.

Worse, if there were similar appliances for NixBSD, NixOS, etc. then we'd have to update *all of them* whenever dealing with a breaking change.

> So `stateVersion` is a liability for users, and it's not even necessary. I'll add that. 

I don't think I understand you there.  `stateVersion` is a mechanism for deferring breaking changes until the user *explicitely chooses* to deal with them.

Of course it's not *necessary*, in that we could force all users to deal with all breaking changes immediately.  However, doing so seems much more of a liability, as breaking changes would then happen when the user does not expect them.

For instance, #309025 can potentially break a user's ability to remotely access (and gain administrator privileges on) systems.  I would not be keen at all to make it happen at once for all users, rather than on new installs and users who opted into new behaviour.
