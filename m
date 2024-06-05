From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ssh: use upstream's default cryptographic algorithms
Date: Wed, 05 Jun 2024 18:57:54 +0000
Message-ID: <316934.c2150751401@nixpkgs.nixlore.dev>
In-Reply-To: <316934@nixpkgs.nixlore.dev>
References: <316934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316934#issuecomment-2150751401
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello,

The given arguments seem fair to me however I'm a bit worried of re-introducing weak cryptography primitives by default. This seems like a regression and I would not be surprised if we end up getting issues from people getting suddenly a worse reports from <INSERT_YOUR_FAVORITE_COMMERCIAL_AUTOMATIC_PENTEST_TOOL> (or things like `ssh-audit` as shown in this PR).

I'm mostly worried about 2 things:
* re-introducing things like `hmac-sha1` or `umac-64@openssh.com` to the list of MACs
* (to a lesser extend) adding additional kex algos based on DH

both are arguably not something that is future proof.

We might have a middle ground solution that makes things easier for users wanting to harden their systems while not making it worse for users relying on the default values: `sshd` allows you to add or remove items from its default values using the `+` or `-` characters at the beginning of the list.
For example, right now at the top of your PR I can have `services.openssh.settings.Macs = ["-hmac-sha1" "hmac-sha1-etm@openssh.com" "umac-64@openssh.com"];` and `hmac-sha1` / `hmac-sha1-etm@openssh.com` / `umac-64@openssh.com` will be removed from the available MACs (I agree it feels a bit like a hack :smile: and maybe we should expose an nicer way to control that?).

This approach would allow us to exclude the crypto primitives with the lowest security margins and pick up the new ones proposed by `openssh` (I'm assuming they will be sane...) when we upgrade and also not cause issues with the `linkOpenssl = false;` use case.
