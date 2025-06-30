From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.omnom: test snapshot workflow
Date: Mon, 30 Jun 2025 07:21:28 +0000
Message-ID: <420506.rc2174397812@nixpkgs.nixlore.dev>
In-Reply-To: <420506.patch.9208872b04d6@nixpkgs.nixlore.dev>
References: <420506@nixpkgs.nixlore.dev> <420506.patch.9208872b04d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420506#discussion_r2174397812
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/omnom.nix b/nixos/tests/omnom.nix
> @@ -26,17 +31,116 @@ in
> [...]
> -  # TODO: take a snapshot
>    testScript =
>      { nodes, ... }:
>      # python
>      ''
> +      import re
> +
> +      url = "http://127.0.0.1:${toString servicePort}"

Maybe specify what URL this is? like snapshot_url or target_url
