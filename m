From: "Valodim" <Valodim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] optolith: init at 1.5.2
Date: Sat, 19 Jul 2025 15:28:33 +0000
Message-ID: <423788.rc2217348845@nixpkgs.nixlore.dev>
In-Reply-To: <423788.rc2217345130@nixpkgs.nixlore.dev>
References: <423788@nixpkgs.nixlore.dev> <423788.rc2217345130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423788#discussion_r2217348845
X-GitHub-Login: Valodim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/optolith/package.nix b/pkgs/by-name/op/optolith/package.nix
> @@ -0,0 +1,111 @@
> [...]
> +    autoPatchelfHook
> +    makeWrapper
> +  ];
> +
> +  runtimeInputs = [
> +    libGL.out
> +    # leads to the following error if omitted:
> +    # Zygote could not fork: process_type gpu-process numfds 3 child_pid -1

It was completely non-obvious to me that this error message has anything to do with udev, and I still have no idea why that is even the case. I only found this information by chance when googling it. If you remove libgl you'll get gl-related errors, but removing udev leads to this completely unclear message, that's why I decided to document it if just to make this issue more googlable for similar electron packaged apps.
