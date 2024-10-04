From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rss-bridge: Remove pkg patch, adapt nixos service
Date: Fri, 04 Oct 2024 13:05:18 +0000
Message-ID: <331295.c2393665210@nixpkgs.nixlore.dev>
In-Reply-To: <331295@nixpkgs.nixlore.dev>
References: <331295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331295#issuecomment-2393665210
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've now adapted the module to explicitly expose FileCache.path as an option, and still allow about anything else in the config file. One compromise: No other config option except enabled_bridges (which is explicitly handled) allows to use lists (the ini format type restricts this). But that should be fine for now.
It was tested with vastly varying config options with the help of nixos-shell, all seems fine.
