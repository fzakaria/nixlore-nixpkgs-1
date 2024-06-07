From: "dpc" <dpc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fedimint: init at 0.3.2-rc.0
Date: Fri, 07 Jun 2024 22:09:22 +0000
Message-ID: <316309.rc1631743622@nixpkgs.nixlore.dev>
In-Reply-To: <316309.rc1631682302@nixpkgs.nixlore.dev>
References: <316309@nixpkgs.nixlore.dev> <316309.rc1631682302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316309#discussion_r1631743622
X-GitHub-Login: dpc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fe/fedimint/package.nix b/pkgs/by-name/fe/fedimint/package.nix
> @@ -0,0 +1,98 @@
> [...]
> +  ] ++ lib.optionals stdenv.isDarwin [
> +    Security
> +    libiconv
> +    Security
> +    SystemConfiguration
> +  ];
> +
> +  outputs = [ "out" "fedimintCli" "fedimint" "gateway" "gatewayCli" "devimint" ];

I'm not sure. These are relatively heavy (because Rust, and because these binaries include a logic-heavy Fedimint client library), and Fedimint is a distributed system with multiple actors with different roles. There are clients, there are distributed peers in a federation, there are gateways, there are binaries integrating gateways with other systems as plugins, there is a sandbox testing utility, etc.

Once I settled on multiple-outputs approach, it seemed relatively simple to just throw everything in into role-specific output. IIUC, whoever wants all binaries together can just use the default output.
