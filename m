From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dhcpcd: update sandboxing options
Date: Sun, 05 Jan 2025 16:05:29 +0000
Message-ID: <349041.rc1903299189@nixpkgs.nixlore.dev>
In-Reply-To: <349041.patch.21bb7ea94809@nixpkgs.nixlore.dev>
References: <349041@nixpkgs.nixlore.dev> <349041.patch.21bb7ea94809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349041#discussion_r1903299189
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/dhcpcd.nix b/nixos/modules/services/networking/dhcpcd.nix
> @@ -275,7 +276,7 @@ in
>              RestrictSUIDSGID = true;
>              SystemCallFilter = [
>                "@system-service"
> -              "~@aio" "~@chown" "~@keyring" "~@memlock"
> +              "~@aio" "~@keyring" "~@memlock" "~@mount" "~@privileged" "~@resources"

Why did you remove chown?
