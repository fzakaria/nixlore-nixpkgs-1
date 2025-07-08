From: "alois31" <alois31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lvm2: build binaries also when linking statically
Date: Tue, 08 Jul 2025 16:47:40 +0000
Message-ID: <422888.rc2192995579@nixpkgs.nixlore.dev>
In-Reply-To: <422888.rc2189345563@nixpkgs.nixlore.dev>
References: <422888@nixpkgs.nixlore.dev> <422888.rc2189345563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422888#discussion_r2192995579
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/lvm2/common.nix b/pkgs/os-specific/linux/lvm2/common.nix
> @@ -14,9 +14,6 @@
>    udevSupport ? !stdenv.hostPlatform.isStatic,
>    udev,
>    udevCheckHook,
> -  onlyLib ? stdenv.hostPlatform.isStatic,

I removed these parameters because they were only introduced to fix the static compilation, however I am not against restoring them if you think they are useful API. As one of the package maintainers I will leave it to your judgement.
