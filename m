From: "Lindenk" <Lindenk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/forgejo: change `cfg.database.createDatabase` default from `true` to `false`
Date: Tue, 03 Jun 2025 16:02:48 +0000
Message-ID: <413498.c2936118934@nixpkgs.nixlore.dev>
In-Reply-To: <413498@nixpkgs.nixlore.dev>
References: <413498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413498#issuecomment-2936118934
X-GitHub-Login: Lindenk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does any other module do this? I would argue it's bad practice for a module to enable and configure another module silently by default

It's also still incorrect behavior if `host` is set to anything remote

The main issue here is that it's not only running sql, but it's also enabling postgres on the system forgejo is running on. It would be much more intuitive if it only ran it's SQL against the configured `host` and didn't assume the user wants to run a database on the same system

Lastly if another system (such as patroni) is enabled, this default will clobber the database on the current system, meaning any patroni clusters using the system as a node will cause the node to fail and break filesystem permissions (or worse). 

Since nixos documentation is scarce (and this is clearly undocumented), leaving in a footgun by default like this seems like a awful design choice
