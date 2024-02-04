From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/filesystems: init overlayfs
Date: Sun, 04 Feb 2024 14:06:45 +0000
Message-ID: <286176.rc1477319498@nixpkgs.nixlore.dev>
In-Reply-To: <286176.rc1477286705@nixpkgs.nixlore.dev>
References: <286176@nixpkgs.nixlore.dev> <286176.rc1477286705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286176#discussion_r1477319498
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/overlayfs.nix b/nixos/modules/tasks/filesystems/overlayfs.nix
> @@ -0,0 +1,151 @@
> [...]
> +  # Returns a service that creates the required directories before the mount is
> +  # created.
> +  preMountService = _name: fs:
> +    let
> +      rwName = "rw-${utils.escapeSystemdPath fs.mountPoint}";
> +
> +      # The scripted initrd contains some magic to add the prefix to the
> +      # paths just in time, so we don't add it here.

Yeah I'm not opposed to removing the magic but doing so in this PR would make the PR much more critical than it needs to be.
