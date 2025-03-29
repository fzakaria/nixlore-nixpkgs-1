From: "sorki" <sorki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/conduit: add global.registration_token option
Date: Sat, 29 Mar 2025 08:36:11 +0000
Message-ID: <267930.c2763234792@nixpkgs.nixlore.dev>
In-Reply-To: <267930@nixpkgs.nixlore.dev>
References: <267930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267930#issuecomment-2763234792
X-GitHub-Login: sorki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't think we should encourage to put secrets in the nix store. We should probably rather expose `serviceConfig.EnvironmentFile`.

No, passing it via environment is not supported by conduit and this is way more complicated and requires script that runs before that messes with a config file for very little gain (i.e. someone with access to your nix store digs out the registration password on your conduit server and registers on it and then what. If I share my computer with someone I'll gladly tell them the registration password for my personal matrix server that I might nuke at any time :)).

I've just realized that this can be set in users config without being present in modules options thanks to the freeform type. Closing, sorry for the noise.
