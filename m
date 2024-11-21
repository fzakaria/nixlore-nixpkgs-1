From: "Kamillaova" <Kamillaova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] containerd: 1.7.23 -> 2.0.0
Date: Thu, 21 Nov 2024 09:56:34 +0000
Message-ID: <356618.rc1851717775@nixpkgs.nixlore.dev>
In-Reply-To: <356618.patch.711aab6d45fc@nixpkgs.nixlore.dev>
References: <356618@nixpkgs.nixlore.dev> <356618.patch.711aab6d45fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356618#discussion_r1851717775
X-GitHub-Login: Kamillaova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/containerd/package.nix b/pkgs/by-name/co/containerd/package.nix
> @@ -1,56 +1,103 @@
> [...]
> +  postPatch = "patchShebangs .";
> +
>    vendorHash = null;
>  
> -  nativeBuildInputs = [ go-md2man installShellFiles util-linux ];
> +  strictDeps = true;
> +
> +  nativeBuildInputs = [

`nativeBuildInputs = [ util-linux ] ++ lib.optional withMan go-md2man;`
