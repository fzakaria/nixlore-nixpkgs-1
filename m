From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] darwin.libiconv: 50 -> 99 and move to pkgs/by-name
Date: Sat, 27 Apr 2024 13:35:50 +0000
Message-ID: <301354.rc1581831973@nixpkgs.nixlore.dev>
In-Reply-To: <301354.rc1581560292@nixpkgs.nixlore.dev>
References: <301354@nixpkgs.nixlore.dev> <301354.rc1581560292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301354#discussion_r1581831973
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libiconv-darwin/package.nix b/pkgs/by-name/li/libiconv-darwin/package.nix
> @@ -0,0 +1,97 @@
> [...]
> +    runHook preInstallCheck
> +    meson test --no-rebuild
> +    runHook postInstallCheck
> +  '';
> +
> +  passthru.updateScript = gitUpdater { rev-prefix = "libiconv-"; };
> +
> +  __structuredAttrs = true;

Correct. The other packages are included in this PR because it adds `darwin.libiconv` to `darwin-aliases.nix`, which means it can’t be used in nixpkgs anymore. I didn’t want to change other packages beyond what’s needed for them to evaluate and build.
