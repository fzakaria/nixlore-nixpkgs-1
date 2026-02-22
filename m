From: "DaRacci" <DaRacci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/seaweedfs: init
Date: Sun, 22 Feb 2026 07:28:23 +0000
Message-ID: <353890.rc2837299448@nixpkgs.nixlore.dev>
In-Reply-To: <353890.patch.e8492bacc2a0@nixpkgs.nixlore.dev>
References: <353890@nixpkgs.nixlore.dev> <353890.patch.e8492bacc2a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353890#discussion_r2837299448
X-GitHub-Login: DaRacci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/seaweedfs.nix b/nixos/modules/services/network-filesystems/seaweedfs.nix
> @@ -0,0 +1,772 @@
> [...]
> +              };
> +            };
> +            f = {
> +              "${baseDir}/.seaweedfs/filer.toml" = {
> +                mode = "0644";
> +                user = "seaweedfs";
> +                group = "seaweedfs";
> +                content = cfg.filer.tomlConfig;

The option `content` doesn't exist, I believe this should be using the `argument` option, according to [tmpfiles.d(5)](https://www.freedesktop.org/software/systemd/man/latest/tmpfiles.d.html#Argument) If provided to a mode f+ tmpfile it will set the content of the file, you will also want to change this to an f+ mode file so that content is always written, currently if a previous file exists f mode would not write to it.
