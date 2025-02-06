From: "wenjinnn" <wenjinnn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rofi-network-manager: init at 2024-09-03
Date: Thu, 06 Feb 2025 02:22:03 +0000
Message-ID: <379331.rc1943982817@nixpkgs.nixlore.dev>
In-Reply-To: <379331.rc1943520089@nixpkgs.nixlore.dev>
References: <379331@nixpkgs.nixlore.dev> <379331.rc1943520089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379331#discussion_r1943982817
X-GitHub-Login: wenjinnn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/rofi-network-manager/package.nix b/pkgs/by-name/ro/rofi-network-manager/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +    install -Dm 0755 network-manager.sh $out/bin/rofi-network-manager
> +  '';
> +
> +  wrapperPath = lib.makeBinPath (
> +    [
> +      coreutils
> +      libnotify
> +      sudo

Thanks for point that out. Resolve it by replacing `sudo` in the source code with `/run/wrappers/bin/sudo`
