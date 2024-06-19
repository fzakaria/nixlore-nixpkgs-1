From: "D4ndellion" <D4ndellion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/bluemap: fix defaults issue with `services.bluemap.host`
Date: Wed, 19 Jun 2024 15:34:05 +0000
Message-ID: <320836.c2178993214@nixpkgs.nixlore.dev>
In-Reply-To: <320836@nixpkgs.nixlore.dev>
References: <320836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320836#issuecomment-2178993214
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Woops! Thanks for noticing!

A problem with this approach is that you now have to read the module source to find out that it's hosted on `bluemap.${domain}`. You could fix this by describing it in `defaultText` maybe?

A bigger issue is probably that you can't now refer to `config.services.bluemap.host` to get the domain since this would be `null` - even though the nginx host is listening on `bluemap.${domain}`

Maybe we could just remove the default entirely?
