From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/miniflux: vendor & use upstream systemd service
Date: Mon, 21 Oct 2024 17:01:36 +0000
Message-ID: <325037.rc1809183563@nixpkgs.nixlore.dev>
In-Reply-To: <325037.rc1807456583@nixpkgs.nixlore.dev>
References: <325037@nixpkgs.nixlore.dev> <325037.rc1807456583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325037#discussion_r1809183563
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/miniflux/package.nix b/pkgs/by-name/mi/miniflux/package.nix
> @@ -24,6 +24,10 @@ buildGoModule rec {
>    postInstall = ''
>      mv $out/bin/miniflux.app $out/bin/miniflux
>      installManPage miniflux.1
> +
> +    # Upstream vendors a Systemd service.

Pushed some changes, I believe now it's correct. `miniflux: vendor upstream systemd service` makes sense because we're taking something from external, and moving it into the package. Do let me know if there are any more changes to apply. 

*Hoping this PR doesn't sit idle for months because of a blocking review followed by months of silence*
