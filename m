From: "charludo" <charludo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/ddclient: generic secrets
Date: Tue, 16 Sep 2025 13:47:54 +0000
Message-ID: <423898.c3298861582@nixpkgs.nixlore.dev>
In-Reply-To: <423898@nixpkgs.nixlore.dev>
References: <423898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423898#issuecomment-3298861582
X-GitHub-Login: charludo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I now added two assertions that ensure that secretsFile is not set when passwordFile is set or when nsupdate is set as the protocol. That second one also ensures that nsupdate and passwordFile are not conflicting as a convenient side benefit.

I think the second assertion is a mistake.

The assertion reads:
https://github.com/NixOS/nixpkgs/blob/c23193b943c6c689d70ee98ce3128239ed9e32d1/nixos/modules/services/networking/ddclient.nix#L270-L273

but further up, we have this:
https://github.com/NixOS/nixpkgs/blob/c23193b943c6c689d70ee98ce3128239ed9e32d1/nixos/modules/services/networking/ddclient.nix#L48-L51

i.e. `passwordFile` is required for `nsupdate` protocol, but the assertion forbids usage of `nsupdate` protocol and `passwordFile` together.
