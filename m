From: "x86pup" <x86pup@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/conduwuit: init
Date: Mon, 04 Nov 2024 21:02:56 +0000
Message-ID: <353651.rc1828385658@nixpkgs.nixlore.dev>
In-Reply-To: <353651.patch.5161dce85569@nixpkgs.nixlore.dev>
References: <353651@nixpkgs.nixlore.dev> <353651.patch.5161dce85569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353651#discussion_r1828385658
X-GitHub-Login: x86pup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/conduwuit.nix b/nixos/modules/services/matrix/conduwuit.nix
> @@ -0,0 +1,165 @@
> [...]
> +            readOnly = true;
> +            description = ''
> +              Path to the conduwuit database, the directory where conduwuit will save its data.
> +              Note that due to using the DynamicUser feature of systemd, this value should not be changed
> +              and is set to be read only.
> +            '';
> +          };
> +          global.database_backend = lib.mkOption {

I might actually prefer if this is just removed all together. Because we only support RocksDB, and have no intentions or plans to support any other databases for quite a long time, this config option is a no-op and does not do anything in conduwuit, so it's just unnecessary.
