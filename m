From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] astro-language-server: init at 2.10.0
Date: Fri, 28 Jun 2024 10:22:33 +0000
Message-ID: <309100.rc1658479285@nixpkgs.nixlore.dev>
In-Reply-To: <309100.rc1658316505@nixpkgs.nixlore.dev>
References: <309100@nixpkgs.nixlore.dev> <309100.rc1658316505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309100#discussion_r1658479285
X-GitHub-Login: doronbehar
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

> Interesting that it is not done automatically in the fixup phase and that `patchShebangs $out/bin/astro-ls` doesn't make this change.
> 
> ```
> astro-language-server> Running phase: installPhase
> astro-language-server> patching script interpreter paths in /nix/store/0f2wyr8qf2v5np9cjlfrglxgvqiz29dz-astro-language-server-2.10.0/bin/astro-ls
> astro-language-server> Running phase: fixupPhase
> ```

Could it be because it is not executable?
