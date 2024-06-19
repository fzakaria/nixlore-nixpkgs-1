From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos-option: rewrite as a nix script
Date: Wed, 19 Jun 2024 23:59:05 +0000
Message-ID: <313497.r2123712405@nixpkgs.nixlore.dev>
In-Reply-To: <313497@nixpkgs.nixlore.dev>
References: <313497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313497#pullrequestreview-2123712405
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm actively testing this out. There are definitely some sharp edges, some of them issues in this tool and some of them issues in the codebase.

- https://github.com/NixOS/nixpkgs/pull/320850
- https://github.com/NixOS/nixpkgs/pull/320846 (but this will be likely rejected)
- https://github.com/NixOS/nixpkgs/pull/320836
- https://github.com/NixOS/nixpkgs/pull/320830

There are likely many others. This was sufficient to get most options printed.

As I do use flakes to configure my NixOS system, I am using a mildly modified version as testing fodder, where I pass `--arg nixos (builtins.getFlake "github:philiptaron/flock.nix/eeeeeee").nixosConfigurations.zebul` to interrogate that flake's configuration.
