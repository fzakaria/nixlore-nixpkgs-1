From: "Princemachiavelli" <Princemachiavelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tailscale: add `state` option
Date: Sun, 18 Feb 2024 06:38:58 +0000
Message-ID: <289431.c1950979753@nixpkgs.nixlore.dev>
In-Reply-To: <289431@nixpkgs.nixlore.dev>
References: <289431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289431#issuecomment-1950979753
X-GitHub-Login: Princemachiavelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are the other `--state` values of interest? We could set a generic option with a type like:
`with lib.types; oneOf [ null path (strMatching "arn:aws:ssm:[^\s]+") (strMatching "kube:[^\s]+") (enum [ "mem:" ]) ]` to support all of the valid state backends.  The SSM backend seems like it could be useful for anyone using NixOS on AWS.

We could also add an `extraFlags` list option, since ATM custom flags can only be added by redefining the entire `FLAGS` environment variable.
