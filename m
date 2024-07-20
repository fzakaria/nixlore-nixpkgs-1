From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib: add getFirstOutput
Date: Sat, 20 Jul 2024 21:08:19 +0000
Message-ID: <327114.rc1685535976@nixpkgs.nixlore.dev>
In-Reply-To: <327114.rc1685533929@nixpkgs.nixlore.dev>
References: <327114@nixpkgs.nixlore.dev> <327114.rc1685533929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327114#discussion_r1685535976
X-GitHub-Login: emilazy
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

I guess the question is whether there’s any use‐case where you wouldn’t want `out` in here. Without the `or pkg`, I could imagine circumstances where you might want `null` instead, but if we’re falling back to `pkg` I think there’s no reason you wouldn’t want `pkg.out` if available instead.
