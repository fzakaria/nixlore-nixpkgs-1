From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] exiled-exchange-2: init at 0.9.4
Date: Fri, 21 Feb 2025 17:00:57 +0000
Message-ID: <378980.rc1965883467@nixpkgs.nixlore.dev>
In-Reply-To: <378980.patch.87a30e12c58b@nixpkgs.nixlore.dev>
References: <378980@nixpkgs.nixlore.dev> <378980.patch.87a30e12c58b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378980#discussion_r1965883467
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ex/exiled-exchange-2/package.nix b/pkgs/by-name/ex/exiled-exchange-2/package.nix

Can we add an automatic package update script using `nix-update`? See [documentation](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#automatic-package-updates). Try to manually test it by first manually decreasing the version and running `nix-shell maintainers/scripts/update.nix --argstr package <package_name>`.
```nix
passthru = {
  updateScript = nix-update-script {
    extraArgs = [
      "--version-regex"
      "[^-]*"
    ];
  };
};
```
The version regex is for skipping developer versions, e.g., `v0.7.0-dev`.
