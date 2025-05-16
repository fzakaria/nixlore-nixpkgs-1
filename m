From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nix search` prints warnings due to deprecated package sets
Date: Fri, 16 May 2025 13:27:31 +0000
Message-ID: <407398.c2886728097@nixpkgs.nixlore.dev>
In-Reply-To: <407398@nixpkgs.nixlore.dev>
References: <407398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/407398#issuecomment-2886728097
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also, [@emilazy](https://github.com/emilazy) as the author of [#400646](https://github.com/NixOS/nixpkgs/pull/400646), do you know if it would be easy to migrate some of the `darwin.*` warnings to use `lib.warnOnInstantiate` as-is? I think this boils down to "are the things that are being warned about derivations".

Sorta. The old SDKs are attribute sets which contain derivations a couple levels down. The rest of them should be packages directly. So it should be possible to migrate them, but for the SDKs it’s not just as simple as replacing the function. (I didn’t know about `lib.warnOnInstantiate`, sorry.)
