From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS modules should not set environment variables to executable names available in $PATH
Date: Fri, 17 May 2024 12:21:34 +0000
Message-ID: <311207.c2117479898@nixpkgs.nixlore.dev>
In-Reply-To: <311207@nixpkgs.nixlore.dev>
References: <311207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/311207#issuecomment-2117479898
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> for non executable references to the nix store and for executable refrences to the nix store that are not in `/run/current_system/sw/bin`

That's actually a good point; those can exist. Executables that should be uniform globally but should not be in the global `$PATH`.

I believe that's what the `libexec` convention is for, so `/run/current-system/sw/libexec/` would be the logical place to put these.

> I had idea to make a new directory under system build, in similar way how etc is, to store symlinks to the nix store, which would stay the same even if those references to nix store after `nixos-rebuild test` would be updated.

This part I don't understand. How would they "stay the same"? Bound by what scope?

The difficulty here is that the first set must get there in some way but a boot is indistinguishable from a subsequent activation (I believe).
