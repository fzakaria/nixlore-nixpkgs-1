From: "aionescu" <aionescu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: umask from `/etc/login.defs` is not applied
Date: Mon, 24 Nov 2025 16:15:19 +0000
Message-ID: <346922.c3571600542@nixpkgs.nixlore.dev>
In-Reply-To: <346922@nixpkgs.nixlore.dev>
References: <346922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346922#issuecomment-3571600542
X-GitHub-Login: aionescu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In my PR adding `pam_umask` (https://github.com/NixOS/nixpkgs/pull/464322), I chose to keep the default at `0077` but disable the PAM module by default, both so that the existing `0022` default is preserved without needing a `stateVersion` check, and so that my PR only touches one file.

I do think in the long-term it'd be good to switch to `0077` by default, and I see two ways to do that (assuming we have a `pam_umask` module, either via my PR or otherwise):
* Keep the `loginDefs` default at `0077` but disable `pam_umask` by default, with a `stateVersion` check that enables `pam_umask` by default at state version `XX.YY`.
* Change the `loginDefs` default to `0022` now and _enable_ `pam_umask` by default, with a `stateVersion` check that sets the `loginDefs` default to `0077` at state version `XX.YY`.

In either case, users on old `stateVersion`s can manually opt into the new behavior (by enabling `pam_umask` in option 1, or setting `loginDefs.settings.UMASK` in option 2).

I think Option 1 is closer to what other distros do, since, based on the myriad of tutorials I found online about adding `pam_umask`, it seems other distros also don't enable it by default.

I'm happy to implement either of these in my PR.
