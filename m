From: "Zuruuh" <Zuruuh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php.extensions.uuid: init at v1.2.1
Date: Mon, 02 Dec 2024 08:49:15 +0000
Message-ID: <360352.c2510914653@nixpkgs.nixlore.dev>
In-Reply-To: <360352@nixpkgs.nixlore.dev>
References: <360352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360352#issuecomment-2510914653
X-GitHub-Login: Zuruuh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After looking into it, it seems the `libuuid` package is `null` on darwin because of this line https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/all-packages.nix#L12372
```nix
libuuid = if stdenv.hostPlatform.isLinux
    then util-linuxMinimal
    else null;
```

Though on `search.nixos.org` the `libuuid` package is indeed available on `aarch64-darwin` and `x86_64-darwin` https://search.nixos.org/packages?channel=24.11&type=packages&query=libuuid 🤔 honestly I'm not sure what to do. I've tried looking into the `libossp_uuid` library instead but the php extension isn't compatible with it
