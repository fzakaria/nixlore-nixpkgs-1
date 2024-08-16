From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ups: run upsmon as non-root user "nutmon" by default
Date: Fri, 16 Aug 2024 05:59:42 +0000
Message-ID: <318630.c2292869018@nixpkgs.nixlore.dev>
In-Reply-To: <318630@nixpkgs.nixlore.dev>
References: <318630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318630#issuecomment-2292869018
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If a user was generated and used, I know I would want a way to configure that (at least to turn it off to replace with my custom configured user). At that point, with how easy it is to generate users, why no just have the user do it themself.

That doesn't really explain a use case except for "because we can". What exactly do you want to customize? User name? Additional groups? (That can be done by extending/overriding a base user provided by NixOS.)

After reading https://networkupstools.org/docs/man/upsmon.conf.html (the RUN_AS_USER part), I think this patch is going in the wrong direction.

The way I think it should work is that NixOS generates a user (e.g. "nutmon" as suggested by upstream) and ensures the config file is readable for that user, so that reloading works. (This is actually how it works today, except that the generated user is "root".) Having to use lib.mkForce to change the user from under NixOS is a good thing; it implies a bit of "I know what I'm doing and accept the risks". Because this patch makes it easier to break the ownership of the config file.
