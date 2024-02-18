From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] purescm: init at 1.8.2
Date: Sun, 18 Feb 2024 21:59:40 +0000
Message-ID: <284235.rc1493856164@nixpkgs.nixlore.dev>
In-Reply-To: <284235.rc1493400469@nixpkgs.nixlore.dev>
References: <284235@nixpkgs.nixlore.dev> <284235.rc1493400469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284235#discussion_r1493856164
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pu/purescm/package.nix b/pkgs/by-name/pu/purescm/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +      mkdir -p $out/share/${pname}
> +      cp -r node_modules/ $out/share/${pname}
> +      mkdir -p $out/bin
> +      ln -s $out/share/${pname}/node_modules/.bin/purescm $out/bin
> +
> +    '';
> +
> +    passthru.tests = if lib.versionOlder "1.0.1" version then { } else {

Either is fine for me but if we keep the current version, I think we should drop the dead code.
