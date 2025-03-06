From: "dcarosone" <dcarosone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/ssh: disable `authorizedKeysInHomedir` by default (v2)
Date: Thu, 06 Mar 2025 00:13:20 +0000
Message-ID: <350097.c2702371653@nixpkgs.nixlore.dev>
In-Reply-To: <350097@nixpkgs.nixlore.dev>
References: <350097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350097#issuecomment-2702371653
X-GitHub-Login: dcarosone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[also mod hat off]

> I'm concerned about the behaviour being more surprising: declaratively adding keys for one user, would break access for others if they still used ~/.ssh/authorized_keys

Yes, this is exactly the issue with smart, or even different/unusual, defaults.

One suggestion, for discovery:

The documentation for [services.openssh.authorizedKeysInHomedir](https://search.nixos.org/options?channel=unstable&show=services.openssh.authorizedKeysInHomedir&query=services.openssh) refers to [users.users.\<name\>.openssh.authorizedKeys.keys](https://search.nixos.org/options?channel=unstable&show=users.users.%3Cname%3E.openssh.authorizedKeys.keys&query=users.users.%3Cname%3E.openssh.authorizedKeys.keys), which is fine, but what may be more useful here is a link in the other direction, so that someone setting keys explicitly in nix can see that there is an option needed to make the declarative user keys exhaustive/exclusive.
