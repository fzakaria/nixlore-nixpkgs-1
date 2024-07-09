From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shpool: init at 0.6.2
Date: Tue, 09 Jul 2024 13:26:21 +0000
Message-ID: <325212.rc1670530514@nixpkgs.nixlore.dev>
In-Reply-To: <325212.patch.de854beb4acc@nixpkgs.nixlore.dev>
References: <325212@nixpkgs.nixlore.dev> <325212.patch.de854beb4acc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325212#discussion_r1670530514
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shpool/package.nix b/pkgs/by-name/sh/shpool/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +  # (such as systemd socket, ssh socket), and some of them
> +  # have race conditions. They don't print their full name,
> +  # tried skipping them but failed
> +  doCheck = false;
> +
> +  postInstall = lib.optionalString stdenv.isLinux ''
> +    install -Dm444 systemd/shpool.service $out/lib/systemd/user/shpool.service
> +    install -Dm444 systemd/shpool.socket $out/lib/systemd/user/shpool.socket

```suggestion
    install -Dm444 systemd/shpool.service -t $out/lib/systemd/user
    install -Dm444 systemd/shpool.socket -t $out/lib/systemd/user
```
