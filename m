From: "errnoh" <errnoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ZLUDA: init at 3
Date: Mon, 04 Mar 2024 14:54:59 +0000
Message-ID: <288644.c1976767294@nixpkgs.nixlore.dev>
In-Reply-To: <288644@nixpkgs.nixlore.dev>
References: <288644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288644#issuecomment-1976767294
X-GitHub-Login: errnoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It seems like this is a issue with `vergen` < 8.0.0-beta1 not supporting being run in a directory without a `.git` folder. If we can patch `zluda` to use a newer version we will probably get past the above error. I might try my hands at this next week if no-one else has time to do it.

Did some testing during weekend, using `cargoPatches` for the changes but so far no luck. Again very likely to be due to not really taking the time to learn rust packaging properly :sweat_smile:. Naively just updating to 8.3.1 didn't seem to work for me, neither did some testing I did with beta versions of 9 and `vergen-gix`. But that said, I was mostly just modifying `Cargo.lock`, `zluda/Cargo.toml`  and `zluda_rt/Cargo.toml` manually on the patch files without properly testing if the changes even worked outside of nix build so the errors might've been caused by human errors :shrug:

So @ulrikstrid if you have time to test that idea properly I'd appreciate :)
