From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/macos-builder.nix: Explain why and how to keep it stateless
Date: Tue, 09 Jul 2024 16:30:06 +0000
Message-ID: <325674.c2218144065@nixpkgs.nixlore.dev>
In-Reply-To: <325674@nixpkgs.nixlore.dev>
References: <325674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325674#issuecomment-2218144065
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > 2. this still creates more of a barrier to depending on `stateVersion` (at least for modules which are enabled by default or in that profile)
>
> I don't see this as a bad thing.

Sorry to insist, but _why_?  It's not clear to me what's the intent (and it does not seem to be documented) beyond “make people not use `stateVersion`.”

> > what's there to work around `stateVersion` being ⊥
>
> I don't think they're workarounds, but a record of compatibility decisions.
> Only the `swraid` one feels a bit like a workaround, but that's ok.

I'm not sure I follow.  Looking at the specific example of OpenSSH, the profile adds `/var/keys/%u_ed25519.pub` to `services.openssh.authorizedKeysFiles`, so that's (presumably?) where the appliance stores SSH keys used to access the builder.

In that case, the value of `services.openssh.authorizedKeysInHomedir` is entirely irrelevant, and setting it to either `true` or `false` in the profile does not convey meaningful information. (in both cases the appliance works the same way)

More generally, I'm having trouble following the logic in making NixOS module maintainers make compatibility decisions about the macos-builder appliance.
