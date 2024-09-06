From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cato-client: init at 5.2.1.1, nixos/cato-client: init
Date: Fri, 06 Sep 2024 01:17:34 +0000
Message-ID: <339533.rc1746364315@nixpkgs.nixlore.dev>
In-Reply-To: <339533@nixpkgs.nixlore.dev>
References: <339533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339533#discussion_r1746364315
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cato/default.nix b/pkgs/applications/networking/cato/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +    substituteInPlace "$out/lib/systemd/system/cato-client.service" --replace /usr/sbin/ "$out/bin/"
> +    cat "$out/lib/systemd/system/cato-client.service"
> +
> +    mkdir -p $out/bin
> +    mv usr/sbin/* $out/bin
> +    mv usr/bin/* $out/bin
> +
> +    mv ./usr/local/share $out/share

Similar to etc, why is this being copied?
