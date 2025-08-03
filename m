From: "fidgetingbits" <fidgetingbits@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lgtv-ip-control: init at 4.3.0
Date: Sun, 03 Aug 2025 14:00:40 +0000
Message-ID: <421943.rc2249990016@nixpkgs.nixlore.dev>
In-Reply-To: <421943.rc2249088341@nixpkgs.nixlore.dev>
References: <421943@nixpkgs.nixlore.dev> <421943.rc2249088341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421943#discussion_r2249990016
X-GitHub-Login: fidgetingbits
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lg/lgtv-ip-control/package.nix b/pkgs/by-name/lg/lgtv-ip-control/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +  dontNpmBuild = true;
> +
> +  installPhase = ''
> +    runHook preInstall
> +    install -Dm755 bin/lgtv-ip-control.cjs $out/bin/lgtv-ip-control
> +    cp -r dist $out/dist
> +    cp -r node_modules $out/node_modules

Just switching to copy it to `$out/lib` breaks it, so I guess I'd need to add a wrapper with some environment variable pointing node to `$out/lib/node_modules`, since it seems to be expecting `$out/node_modules`? 

I'm not a node person, so not really familiar with what is best practices. Is there a benefit to using `$out/lib`? I see in https://github.com/NixOS/nixpkgs/blob/c2fc586db76b9a7f48cde98ce614f5b8944871a4/doc/languages-frameworks/javascript.section.md it does say the default `installPhase` uses `$out/lib/node_modules/$name` by default, but I'm not sure that means that hierarchy is always preferred. I also see existing packages in nixpkgs that use both `$out/node_modules` or `$out/lib/node_modules`. 

If you don't mind to elaborate, I'm happy to switch it once I understand.
