From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Brave: add arm64 support
Date: Sun, 24 Mar 2024 00:53:58 +0000
Message-ID: <298042.rc1536715911@nixpkgs.nixlore.dev>
In-Reply-To: <298042.rc1535614627@nixpkgs.nixlore.dev>
References: <298042@nixpkgs.nixlore.dev> <298042.rc1535614627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298042#discussion_r1536715911
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/brave/generic.nix b/pkgs/applications/networking/browsers/brave/generic.nix
> @@ -0,0 +1,221 @@
> [...]
> +  installCheckPhase = ''
> +    # Bypass upstream wrapper which suppresses errors
> +    $out/opt/brave.com/brave/brave --version
> +  '';
> +
> +  passthru.updateScript = ./update.sh;
> +
> +  meta = with lib; {

`meta.platforms` is different. brave-arm64 obviously does not run natively in x86-64.
