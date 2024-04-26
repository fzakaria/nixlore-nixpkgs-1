From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] darwin.libiconv: 50 -> 99 and move to pkgs/by-name
Date: Fri, 26 Apr 2024 22:58:30 +0000
Message-ID: <301354.rc1581598332@nixpkgs.nixlore.dev>
In-Reply-To: <301354.rc1581560292@nixpkgs.nixlore.dev>
References: <301354@nixpkgs.nixlore.dev> <301354.rc1581560292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301354#discussion_r1581598332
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

I doubled checked, and all the packages I added in this PR have it. There are some other ones I modified, but I did not change whether they use strict deps or structure attrs.
