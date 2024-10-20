From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] opentrack: 2022.3.0 -> 2023.3.0
Date: Sun, 20 Oct 2024 09:07:24 +0000
Message-ID: <349971.rc1807736694@nixpkgs.nixlore.dev>
In-Reply-To: <349971.patch.77009d21ede7@nixpkgs.nixlore.dev>
References: <349971@nixpkgs.nixlore.dev> <349971.patch.77009d21ede7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349971#discussion_r1807736694
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/opentrack/default.nix b/pkgs/applications/misc/opentrack/default.nix
> @@ -36,18 +37,26 @@ in
> [...]
>  
> -    nativeBuildInputs = [cmake pkg-config ninja copyDesktopItems];
> +    patches = [
> +      # https://github.com/opentrack/opentrack/pull/1754
> +      ./0001-fix-wine-no-wrapper.patch
> +    ];
> +
> +    nativeBuildInputs = [cmake pkg-config ninja copyDesktopItems wine64];

is it only x86_64 now ?
