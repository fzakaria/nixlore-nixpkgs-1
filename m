From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rustdesk: 1.3.0 -> 1.3.1
Date: Tue, 22 Oct 2024 16:28:25 +0000
Message-ID: <349891.rc1811044953@nixpkgs.nixlore.dev>
In-Reply-To: <349891.rc1811042059@nixpkgs.nixlore.dev>
References: <349891@nixpkgs.nixlore.dev> <349891.rc1811042059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349891#discussion_r1811044953
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/rustdesk/package.nix b/pkgs/by-name/ru/rustdesk/package.nix
> @@ -37,53 +37,55 @@
> [...]
>  
> +  env.VCPKG_ROOT = "/homeless-shelter"; # idk man, makes the build go since https://github.com/21pages/hwcodec/commit/1873c34e3da070a462540f61c0b782b7ab15dc84
> +
>    postPatch = ''
>      # Overwrite cargo.lock because the one in the upstream repo has duplicates entries.
>      # It should probably be removed in the next rustdesk update (if they fix their cargoLock)
> -    ln -fs ${./Cargo.lock} Cargo.lock
> +    cp ${./Cargo.lock} Cargo.lock

https://github.com/NixOS/nixpkgs/pull/349891#issuecomment-2424606562
