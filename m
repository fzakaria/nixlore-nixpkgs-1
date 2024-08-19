From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kata-runtime: init at 3.7.0
Date: Mon, 19 Aug 2024 05:41:17 +0000
Message-ID: <334274.rc1721237268@nixpkgs.nixlore.dev>
In-Reply-To: <334274.rc1721068849@nixpkgs.nixlore.dev>
References: <334274@nixpkgs.nixlore.dev> <334274.rc1721068849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334274#discussion_r1721237268
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kata-runtime/package.nix b/pkgs/by-name/ka/kata-runtime/package.nix
> @@ -0,0 +1,118 @@
> [...]
> +    homepage = "https://github.com/kata-containers/kata-containers";
> +    changelog = "https://github.com/kata-containers/kata-containers/releases/tag/${version}";
> +    license = lib.licenses.asl20;
> +    maintainers = with lib.maintainers; [ thomasjm ];
> +    platforms = [
> +      "x86_64-linux"
> +      "aarch64-linux"
> +    ];

The Kata images are being downloaded prebuilt, while the runtime is being built from source. Maybe it would make sense to split the images into their own package and apply this label to that?
