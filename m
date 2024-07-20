From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib: add getFirstOutput
Date: Sat, 20 Jul 2024 20:17:46 +0000
Message-ID: <327114.rc1685530216@nixpkgs.nixlore.dev>
In-Reply-To: <327114.patch.98384afab5a1@nixpkgs.nixlore.dev>
References: <327114@nixpkgs.nixlore.dev> <327114.patch.98384afab5a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327114#discussion_r1685530216
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/attrsets.nix b/lib/attrsets.nix
> @@ -1887,6 +1933,35 @@ rec {
> [...]
> +    ```nix
> +    getInclude pkgs.openssl
> +    => "/nix/store/00000000000000000000000000000000-openssl-1.0.1r-dev"
> +    ```
> +
> +    :::
> +  */
> +  getInclude = getFirstOutput [ "include" "dev" "out" ];

Moved "out" from the getFirstOutput definition to the call site, it's cleaner this way
