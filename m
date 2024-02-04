From: "999eagle" <999eagle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/matrix-synapse: Add UNIX domain socket listener support
Date: Sun, 04 Feb 2024 19:22:29 +0000
Message-ID: <286172.c1925888266@nixpkgs.nixlore.dev>
In-Reply-To: <286172@nixpkgs.nixlore.dev>
References: <286172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286172#issuecomment-1925888266
X-GitHub-Login: 999eagle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From what I've gathered the mode actually has to be an integer but its bits are directly set as the file mode. There is no special handling anywhere because python uses [an octal literal](https://github.com/element-hq/synapse/blob/50a332cf30a6b00e57964746a3c0786822985ab0/synapse/config/server.py#L1009) as default for the mode, so the default value is actually `0o666`, which is 438 in decimal.
The config parser does not seem to do any kind of type conversions so the expectation is that the yaml already contains an integer. I *think* yaml supports octal literals using the same `0o`-syntax, so that's how we should specify the mode.
