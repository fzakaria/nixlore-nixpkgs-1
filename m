From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cato-client: init at 5.2.1.1, nixos/cato-client: init
Date: Fri, 06 Sep 2024 01:12:26 +0000
Message-ID: <339533.rc1746362029@nixpkgs.nixlore.dev>
In-Reply-To: <339533@nixpkgs.nixlore.dev>
References: <339533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339533#discussion_r1746362029
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cato/default.nix b/pkgs/applications/networking/cato/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +    runHook preInstall
> +    mkdir $out
> +    mv etc $out/etc
> +
> +    mv usr/lib $out/lib
> +    mv lib/systemd $out/lib/systemd
> +    substituteInPlace "$out/lib/systemd/system/cato-client.service" --replace /usr/sbin/ "$out/bin/"
> +    cat "$out/lib/systemd/system/cato-client.service"

> cat "$out/lib/systemd/system/cato-client.service"

Leftover snippet from debugging?
