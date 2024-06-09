From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitbutler: init at 0.12.2
Date: Sun, 09 Jun 2024 19:13:29 +0000
Message-ID: <318101.rc1632373730@nixpkgs.nixlore.dev>
In-Reply-To: <318101.rc1632135298@nixpkgs.nixlore.dev>
References: <318101@nixpkgs.nixlore.dev> <318101.rc1632135298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318101#discussion_r1632373730
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/gitbutler/package.nix b/pkgs/by-name/gi/gitbutler/package.nix
> @@ -0,0 +1,177 @@
> [...]
> +        --set-key="Keywords" --set-value="git;" \
> +        --set-key="StartupWMClass" --set-value="GitButler" \
> +        $out/share/applications/git-butler.desktop
> +    ''
> +    + ''
> +      runHook postInstall
> +    '';
> +

> i have GTX 1660 TI with 535.154.05 drivers

i think that's your problem: your drivers are outdated. the 535 series is no longer supported, so you should be upgrading to either the feature, production, or beta branch (545, 550, and 555 respectively) of the driver. i have a 1660 super on 550 (which `config.boot.kernelPackages.nvidiaPackages.latest` currently refers to) and this works as expected

> the problem is that the error messages are pretty (generic), actually, it doesn't even give an error is just spamming the stdout with AcceleratedSurfaceDMABuf was unable to construct a complete framebuffer and you have to do some search to figure out what this means and how to fix it, I have no problem to do this with other imperative package managers, but with Nix, I expect to things to just work

i can get this. after all, i've dealt with a lot of bugs like these myself with my card over the years 😆 

but i don't think it should be expected for nixpkgs maintainers to keep up with all of these possible issues and adopt the workarounds (that may or may not affect most users and could give an unexpected experience) into their packages. in this case specifically, it seems like it doesn't affect many people, requires a drastic action of disabling composting entirely, can be fixed with one environment variable, and may only be the result of an outdated driver. i don't think this is a fair tradeoff

i think a better solution for this case (and others) would be to help make users aware and avoid endless searching by making an issue. as 535 is actually still available in nixpkgs (i didn't know this until i started writing this part lol) and this may affect all webkitgtk apps, this should probably have it's own dedicated thread that will be easier to find, provide these workarounds, and notify maintainers so they can look into possible fixes as well

> so I can use them real fast with nix run, nix shell to get the job done without all this hassle

it should work with `nix-shell` if `WEBKIT_DISABLE_COMPOSITING_MODE` is already set in your environment - you can even do this declaratively via `environment.sessionVariables`

with `nix shell` you may need to use `--impure`, though
