From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: Support systemd-gpt-auto-root
Date: Sun, 03 Mar 2024 22:27:05 +0000
Message-ID: <282022.rc1510413836@nixpkgs.nixlore.dev>
In-Reply-To: <282022.patch.f1731f2e28ea@nixpkgs.nixlore.dev>
References: <282022@nixpkgs.nixlore.dev> <282022.patch.f1731f2e28ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282022#discussion_r1510413836
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd/initrd.nix b/nixos/modules/system/boot/systemd/initrd.nix
> @@ -342,7 +355,12 @@ in {
>    };
>  
>    config = mkIf (config.boot.initrd.enable && cfg.enable) {
> -    assertions = map (name: {
> +    assertions = [
> +      {
> +        assertion = cfg.root == "fstab" -> any (fs: fs.mountPoint == "/") (builtins.attrValues config.fileSystems);
> +        message = "The ‘fileSystems’ option does not specify your root file system.";

Ah, and here's the other assertion.
