From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/miniflux: vendor & use upstream systemd service
Date: Tue, 22 Oct 2024 00:52:15 +0000
Message-ID: <325037.rc1809701591@nixpkgs.nixlore.dev>
In-Reply-To: <325037.patch.8c7ad41570da@nixpkgs.nixlore.dev>
References: <325037@nixpkgs.nixlore.dev> <325037.patch.8c7ad41570da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325037#discussion_r1809701591
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/miniflux/package.nix b/pkgs/by-name/mi/miniflux/package.nix
> @@ -24,6 +24,11 @@ buildGoModule rec {
>    postInstall = ''
>      mv $out/bin/miniflux.app $out/bin/miniflux
>      installManPage miniflux.1
> +
> +    # Upstream provides a Systemd service.
> +    # Ship it with the package, for usage
> +    # in `systemd.packages`
> +    install -Dm444 packaging/systemd/miniflux.service -t $out/lib/systemd/system

```suggestion
    install -Dm444 packaging/systemd/miniflux.service -t $out/lib/systemd/system
    substituteInPlace $out/lib/systemd/system/miniflux.service \
      --replace-fail "/usr/bin/miniflux" "$out/bin/miniflux"
```

Replacing the binary path in the `.service` unit is something we do in the few packages with this pattern.
