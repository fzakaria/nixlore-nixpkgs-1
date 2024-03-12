From: "nevivurn" <nevivurn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wg-access-server: init at 0.12.1
Date: Tue, 12 Mar 2024 13:10:01 +0000
Message-ID: <272895.rc1521438218@nixpkgs.nixlore.dev>
In-Reply-To: <272895.patch.369cfec06d76@nixpkgs.nixlore.dev>
References: <272895@nixpkgs.nixlore.dev> <272895.patch.369cfec06d76@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272895#discussion_r1521438218
X-GitHub-Login: nevivurn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wg/wg-access-server/package.nix b/pkgs/by-name/wg/wg-access-server/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +    # include frontend so that the nixos module can use it.
> +    cp -r ${ui}/site/ $out/
> +    wrapProgram  $out/bin/wg-access-server \
> +      --prefix PATH : ${lib.makeBinPath [ iptables ]}
> +  '';
> +
> +  passthru = {
> +    updateScript = ./update.sh;

We should add the nixosTests to passthru.tests here as well. The tests currently fail with
```
server # [    6.738923] wg-access-server-start[942]: time="2024-03-12T13:09:29Z" level=fatal msg="Missing WireGuard private key:\n\n    create a key:\n\n        $ wg genkey\n\n    configure via environment variable:\n\n        $ export WIREGUARD_PRIVATE_KEY=\"<private-key>\"\n\n    or configure via flag:\n\n        $ wg-access-server serve --wireguard-private-key=\"<private-key>\"\n\n    or configure via file:\n\n      wireguard:\n        privateKey: \"<private-key>\"\n\n" file="main.go:350"
```
which is complaining about `wireguard.privateKey` or similar.
