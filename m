From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib: add getFirstOutput
Date: Sat, 20 Jul 2024 21:01:58 +0000
Message-ID: <327114.rc1685535319@nixpkgs.nixlore.dev>
In-Reply-To: <327114.rc1685533929@nixpkgs.nixlore.dev>
References: <327114@nixpkgs.nixlore.dev> <327114.rc1685533929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327114#discussion_r1685535319
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/attrsets.nix b/lib/attrsets.nix
> @@ -1798,6 +1799,51 @@ rec {
> [...]
> +    ```nix
> +    getFirstOutput [ "include" "dev" ] pkgs.openssl
> +    => "/nix/store/00000000000000000000000000000000-openssl-1.0.1r-dev"
> +    ```
> +
> +    :::
> +  */
> +  getFirstOutput =

But do we want to maintain the `out` fallback in the `getFirstOutput` version? You argued before, and I maybe concur, that it's cleaner to leave `out` out, and define `getOutput = output: getFirstOutput [ output "out" ]`, instead of `getOutput = output: getFirstOutput [ output ]` and keeping `out` in the definition
