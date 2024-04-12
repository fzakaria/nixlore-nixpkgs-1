From: "malob" <malob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inshellisense: 0.0.1-rc.4 -> 0.0.1-rc.12
Date: Fri, 12 Apr 2024 16:35:48 +0000
Message-ID: <301043.rc1562817530@nixpkgs.nixlore.dev>
In-Reply-To: <301043.rc1562802239@nixpkgs.nixlore.dev>
References: <301043@nixpkgs.nixlore.dev> <301043.rc1562802239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301043#discussion_r1562817530
X-GitHub-Login: malob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/inshellisense/package.nix b/pkgs/by-name/in/inshellisense/package.nix
> @@ -1,17 +1,27 @@
> [...]
> +
> +  # Needed for dependency `@homebridge/node-pty-prebuilt-multiarch`
> +  # On Darwin systems the build fails with,
> +  #
> +  # npm ERR! ../src/unix/pty.cc:413:13: error: use of undeclared identifier 'openpty'
> +  # npm ERR!   int ret = openpty(&master, &slave, nullptr, NULL, static_cast<winsi ze*>(&winp));
> +  #
> +  # when `node-gyp` tries to build the dep. The below allows `npm` to download the prebuilt binary.

Assuming you mean `npmDepsHash`? If so, I don't think so. It's building for me on all of `x86_64-darwin` and `aarch64-{darwin,linux}`.
