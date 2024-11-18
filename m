From: "Kamillaova" <Kamillaova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] containerd: 1.7.23 -> 2.0.0
Date: Mon, 18 Nov 2024 08:08:19 +0000
Message-ID: <356618.rc1846051107@nixpkgs.nixlore.dev>
In-Reply-To: <356618.rc1846043491@nixpkgs.nixlore.dev>
References: <356618@nixpkgs.nixlore.dev> <356618.rc1846043491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356618#discussion_r1846051107
X-GitHub-Login: Kamillaova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/containerd/package.nix b/pkgs/by-name/co/containerd/package.nix
> @@ -1,56 +1,85 @@
> [...]
> -  nativeBuildInputs = [ go-md2man installShellFiles util-linux ];
> +  nativeBuildInputs = [
> +    go
> +    go-md2man
> +    util-linux
> +  ];
>  
>    buildInputs = [ btrfs-progs ];

Or maybe just like that, if you're supposed to disable btrfs using `override { btrfs-progs = null; }`

```patch
-  tags = lib.optional (!btrfsSupport) "no_btrfs";
+  tags = lib.optional (btrfs-progs == null) "no_btrfs";
```
