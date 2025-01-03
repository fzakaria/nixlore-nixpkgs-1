From: "kuruczgy" <kuruczgy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dtbloader: init at 1.2.2
Date: Fri, 03 Jan 2025 14:26:49 +0000
Message-ID: <365174.rc1901834360@nixpkgs.nixlore.dev>
In-Reply-To: <365174.patch.eac962017005@nixpkgs.nixlore.dev>
References: <365174@nixpkgs.nixlore.dev> <365174.patch.eac962017005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365174#discussion_r1901834360
X-GitHub-Login: kuruczgy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dt/dtbloader/package.nix b/pkgs/by-name/dt/dtbloader/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +    changelog = "https://github.com/TravMurav/dtbloader/releases/tag/${finalAttrs.version}";
> +    license = lib.licenses.bsd3;
> +    platforms = [
> +      # EFI file only works on aarch64 platforms
> +      "aarch64-linux"
> +    ];
> +    maintainers = with lib.maintainers; [ liberodark ];
> +    mainProgram = "dtbloader.efi";

I don't think setting `mainProgram` here really makes sense. The expectation is that `mainProgram` can be run on the host system, but you certainly cannot just run an efi file in userspace under linux.
