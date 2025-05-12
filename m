From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [staging] {nixos/}systemd: enable BTF; enable {nsresourced,mountfsd}
Date: Mon, 12 May 2025 18:34:42 +0000
Message-ID: <404864.rc2085239609@nixpkgs.nixlore.dev>
In-Reply-To: <404864.patch.2944a5b2ae12@nixpkgs.nixlore.dev>
References: <404864@nixpkgs.nixlore.dev> <404864.patch.2944a5b2ae12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404864#discussion_r2085239609
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -162,6 +167,8 @@
>    withUserDb ? true,
>    withUtmp ? !stdenv.hostPlatform.isMusl,
>    withVmspawn ? true,
> +  withNsresourced ? true,
> +  withMountfsd ? true,

These need to be disabled by `systemdMinimal`.
