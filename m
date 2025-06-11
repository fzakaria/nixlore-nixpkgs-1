From: "Infinidoge" <Infinidoge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tor-browser: optionally enable IPC for Tor service (#414877)
Date: Wed, 11 Jun 2025 23:45:53 +0000
Message-ID: <414991.rc2141274142@nixpkgs.nixlore.dev>
In-Reply-To: <414991.patch.735e05670d11@nixpkgs.nixlore.dev>
References: <414991@nixpkgs.nixlore.dev> <414991.patch.735e05670d11@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414991#discussion_r2141274142
X-GitHub-Login: Infinidoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/tor-browser/package.nix b/pkgs/by-name/to/tor-browser/package.nix
> @@ -261,11 +263,18 @@ lib.warnIf (useHardenedMalloc != null)
> [...]
> +          if useIPCTorService then
> +            ''
> +              lockPref("extensions.torlauncher.control_port_use_ipc", true);
> +              lockPref("extensions.torlauncher.socks_port_use_ipc", true);
> +            ''
> +          else
> +            ""
> +        }

This should probably use `lib.optionalString`
