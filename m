From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/firezone: init module and packages
Date: Tue, 18 Feb 2025 09:51:53 +0000
Message-ID: <374647.rc1959409151@nixpkgs.nixlore.dev>
In-Reply-To: <374647.patch.dabc45ca83fe@nixpkgs.nixlore.dev>
References: <374647@nixpkgs.nixlore.dev> <374647.patch.dabc45ca83fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374647#discussion_r1959409151
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/firezone-relay/package.nix b/pkgs/by-name/fi/firezone-relay/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  buildAndTestSubdir = "relay";
> +  RUSTFLAGS = "--cfg system_certs";
> +
> +  # Required to remove profiling arguments which conflict with this builder
> +  postPatch = ''
> +    rm .cargo/config.toml
> +  '';
> +

```nix
passthru = {
  updateScript = unstableGitUpdater { };
};
```
