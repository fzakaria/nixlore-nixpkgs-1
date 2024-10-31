From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fuse-t: init at 1.0.42
Date: Thu, 31 Oct 2024 17:51:50 +0000
Message-ID: <348804.rc1824913754@nixpkgs.nixlore.dev>
In-Reply-To: <348804.patch.bd7f9aeb1299@nixpkgs.nixlore.dev>
References: <348804@nixpkgs.nixlore.dev> <348804.patch.bd7f9aeb1299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348804#discussion_r1824913754
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fu/fuse-t/package.nix b/pkgs/by-name/fu/fuse-t/package.nix
> @@ -0,0 +1,185 @@
> [...]
> +    homepage = "https://www.fuse-t.org/";
> +    license = [
> +      # libfuse/stubs
> +      lib.licenses.lgpl21Only
> +
> +      # NFS server
> +      # free for non-commercial use, see: https://github.com/macos-fuse-t/fuse-t/blob/main/License.txt
> +      lib.licenses.unfreeRedistributable

I'm a bit concerned about including the unfree NFS server. I believe Hydra doesn't build unfreeRedistributable packages. Wouldn't this cause more popular packages to be dropped from the Darwin binary cache as more packages switch to FUSE-T?

https://github.com/NixOS/nixpkgs/issues/83884
