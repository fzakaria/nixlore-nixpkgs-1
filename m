From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] astro-language-server: init at 2.10.0
Date: Fri, 28 Jun 2024 16:42:32 +0000
Message-ID: <309100.rc1659012933@nixpkgs.nixlore.dev>
In-Reply-To: <309100.rc1658316505@nixpkgs.nixlore.dev>
References: <309100@nixpkgs.nixlore.dev> <309100.rc1658316505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309100#discussion_r1659012933
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/as/astro-language-server/package.nix b/pkgs/by-name/as/astro-language-server/package.nix
> @@ -0,0 +1,102 @@
> [...]
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/{bin,lib/astro-language-server}
> +    cp -r {packages,node_modules} $out/lib/astro-language-server
> +    ln -s $out/lib/astro-language-server/packages/language-server/bin/nodeServer.js $out/bin/astro-ls
> +    substituteInPlace $out/bin/astro-ls \
> +      --replace-fail "#!/usr/bin/env node" "#!${lib.getExe nodejs_22}"

Yeah, I tried using patchShebangs and I'm not sure why it didn't work. This thankfully is a good solution.
