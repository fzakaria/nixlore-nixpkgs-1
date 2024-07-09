From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/macos-builder.nix: Explain why and how to keep it stateless
Date: Tue, 09 Jul 2024 01:08:20 +0000
Message-ID: <325674.c2215945338@nixpkgs.nixlore.dev>
In-Reply-To: <325674@nixpkgs.nixlore.dev>
References: <325674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325674#issuecomment-2215945338
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That's a solution [I mentioned](https://github.com/NixOS/nixpkgs/pull/309025#issuecomment-2215442447) in the PR

I didn't mean to ignore that. I just saw that the error message was incomplete, so I decided to improve it right away. It would have been more diligent to make sure to read everything first.

------


> _why_


This profile is more of an appliance than a normal module. It's supposed to be very low maintenance for users; it just keeps itself up to date by updating Nixpkgs and they don't have to worry about some weird version in the VM's config.


> 1. worse, that “new” default is not exposed in the documentation or in search.nixos.org

It's possible to extend the VM with more configuration, but that's not what it's for.

> \2. this still creates more of a barrier to depending on `stateVersion` (at least for modules which are enabled by default or in that profile)

I don't see this as a bad thing.


> if means in every such case, cruft gets added to the profile, and over time it will become unclear what's actual related to the profile vs. what's there to work around `stateVersion` being ⊥

I don't mind a bunch more definitions getting added to the profile. If anything, it "documents" how the thing behaves.

So far, new definitions have been quite rare, like one or two in the past year.

> what's there to work around `stateVersion` being ⊥

I don't think they're workarounds, but a record of compatibility decisions.
Only the `swraid` one feels a bit like a workaround, but that's ok.
