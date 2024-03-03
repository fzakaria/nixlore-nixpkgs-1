From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: Support systemd-gpt-auto-root
Date: Sun, 03 Mar 2024 22:21:51 +0000
Message-ID: <282022.rc1510412866@nixpkgs.nixlore.dev>
In-Reply-To: <282022.patch.f1731f2e28ea@nixpkgs.nixlore.dev>
References: <282022@nixpkgs.nixlore.dev> <282022.patch.f1731f2e28ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282022#discussion_r1510412866
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/stage-1.nix b/nixos/modules/system/boot/stage-1.nix
> @@ -688,7 +688,7 @@ in
>  
>    config = mkIf config.boot.initrd.enable {
>      assertions = [
> -      { assertion = any (fs: fs.mountPoint == "/") fileSystems;
> +      { assertion = !config.boot.initrd.systemd.enable -> any (fs: fs.mountPoint == "/") fileSystems;

If `config.boot.initrd.systemd.enable` is set, there is no assertion. If `config.boot.initrd.systemd.enable` is not set, there is an assertion when no "/" mountpoint is set.
