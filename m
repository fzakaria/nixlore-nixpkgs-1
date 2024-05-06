From: "mjm" <mjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/consul: add options for registering services
Date: Mon, 06 May 2024 19:53:50 +0000
Message-ID: <309084.c2096795540@nixpkgs.nixlore.dev>
In-Reply-To: <309084@nixpkgs.nixlore.dev>
References: <309084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309084#issuecomment-2096795540
X-GitHub-Login: mjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's a small amount of special behavior here. This option allows specifying services as an attrset, which is a little bit nicer and avoids having to explicitly write `name = "foo"`. And the `id` for each service has a default value based on the service name and the hostname. It's not huge but I find it very nice to use.

I wouldn't mind an option for config that triggers a reload instead of a restart. Any thoughts on what to call such an option?

The `services` option could be built on top of that. But if you don't think that's worth having in NixOS, I can keep that part in my own configs.
