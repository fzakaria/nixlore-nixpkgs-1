From: "Tert0" <Tert0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests/clatd: fix and migrate to runTest
Date: Tue, 04 Mar 2025 00:38:38 +0000
Message-ID: <384866.rc1978429331@nixpkgs.nixlore.dev>
In-Reply-To: <384866.rc1978330368@nixpkgs.nixlore.dev>
References: <384866@nixpkgs.nixlore.dev> <384866.rc1978330368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384866#discussion_r1978429331
X-GitHub-Login: Tert0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/clatd.nix b/nixos/tests/clatd.nix
> @@ -26,229 +26,228 @@
> [...]
>  
> -      # wait for all machines to start up
> -      for machine in client, router, server:
> -        machine.wait_for_unit("network-online.target")
> +    # wait for all machines to start up
> +    for machine in client, router, server:
> +      machine.start_job("network-online.target")
> +      machine.wait_for_unit("network-online.target")

Yes, that works. Should I still start `network-online.target`?
