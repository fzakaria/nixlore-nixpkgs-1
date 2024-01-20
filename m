From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: Support systemd-gpt-auto-root
Date: Sat, 20 Jan 2024 00:25:14 +0000
Message-ID: <282022.rc1460075940@nixpkgs.nixlore.dev>
In-Reply-To: <282022.patch.f1731f2e28ea@nixpkgs.nixlore.dev>
References: <282022@nixpkgs.nixlore.dev> <282022.patch.f1731f2e28ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282022#discussion_r1460075940
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/stage-1.nix b/nixos/modules/system/boot/stage-1.nix
> @@ -685,8 +685,12 @@ in
> [...]
> -      { assertion = any (fs: fs.mountPoint == "/") fileSystems;
> -        message = "The ‘fileSystems’ option does not specify your root file system.";
> +      { assertion = config.boot.initrd.gptAutoRoot.enable != any (fs: fs.mountPoint == "/") fileSystems;
> +        message = ''
> +          The root file system must be specified either with the
> +          ‘fileSystems’ option or with
> +          'boot.initrd.gptAutoRoot.enable', but not both
> +        '';

Tested this assertion manually.
