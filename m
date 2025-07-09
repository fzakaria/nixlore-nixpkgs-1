From: "thevar1able" <thevar1able@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/17]_clickhouse:_25.3.5.42_=E2=86=92_25.7.4.11?=
Date: Wed, 09 Jul 2025 20:04:37 +0000
Message-ID: <423835.rc2195878002@nixpkgs.nixlore.dev>
In-Reply-To: <423835.rc2195709021@nixpkgs.nixlore.dev>
References: <423835@nixpkgs.nixlore.dev> <423835.rc2195709021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423835#discussion_r2195878002
X-GitHub-Login: thevar1able
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clickhouse/generic.nix b/pkgs/by-name/cl/clickhouse/generic.nix
> @@ -0,0 +1,186 @@
> [...]
> +    + lib.optionalString rustSupport ''
> +      cargoSetupPostPatchHook() { true; }
> +    '';
> +
> +  cmakeFlags =
> +    [
> +      "-DENABLE_TESTS=OFF"
> +      "-DENABLE_DELTA_KERNEL_RS=0"

I see, thank you, I'll take another look.
It's not disabled [on our master](https://github.com/ClickHouse/ClickHouse/blob/6863ce55eb7c9aebbca3132b53352685c2dc700b/flake.nix#L84) (however there are other problems).
