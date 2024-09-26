From: "bvngee" <bvngee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwarden-desktop: fix system authentication
Date: Thu, 26 Sep 2024 09:00:33 +0000
Message-ID: <339384.rc1776670751@nixpkgs.nixlore.dev>
In-Reply-To: <339384.rc1776091030@nixpkgs.nixlore.dev>
References: <339384@nixpkgs.nixlore.dev> <339384.rc1776091030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339384#discussion_r1776670751
X-GitHub-Login: bvngee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bitwarden-desktop/package.nix b/pkgs/by-name/bi/bitwarden-desktop/package.nix
> @@ -40,11 +40,22 @@ in buildNpmPackage rec {
> [...]
> +    # The native messaging manifest file (com.8bit.bitwarden.json) and
> +    # the generated autostart desktop entry need to have the path to
> +    # bitwarden-desktop, but since we use our own electron,
> +    # app.getPath("exe") == argv[0] => just electron.
> +    # This replaces all instances of app.getPath("exe") with the path
> +    # to our wrapper script.
> +    pushd apps/desktop/src/
> +    find . -type f -name '*.ts' -exec sed -i "s|app.getPath(\"exe\")|\"$out/bin/bitwarden\"|" {} \;

> This feels brittle.

Understood, that's fair - would you be OK with the manual git patch and substituteAllInPlace approach (as previously described) instead of the current global find/replace?

> I wonder, if you apply the below patch, is this still needed? Reason being that I think this makes the --inherit-argv0 actually have an effect, and I suspect may mean getPath('exe') will be the wrapper instead of the electron.
> Question is then: how is Electron getting the wrong exe path?
> Looking into the source, Electron defers to Chromium which, on Linux, gets the path by resolving /proc/self/exe, so argv0 I guess won’t have an effect on it.

I had a similar thought initially (aside from the /proc/self/exe part which I never discovered) and I believe, even if electron did read from argv0, this solution would still also require a change to electron packaging in nixpkgs, because while electron apps' wrapper scripts *do* set the electron package's argv0 to their wrapper's names, that electron package itself is a wrapper which does *not* set the unwrapped electron binary's argv0 to the one that script inherited (see `cat $(nix eval --raw nixpkgs#electron.outPath)/bin/electron`, no exec -a). That's what I initially noticed and why I went for patching bitwarden instead, as any change that would make it work would be far out of the scope of this PR. But if I'm reading the scripts wrong or you come up with something, let us know!
