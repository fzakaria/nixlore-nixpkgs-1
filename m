From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] gettext: adopt and update
Date: Mon, 20 May 2024 21:29:44 +0000
Message-ID: <299647.rc1607310932@nixpkgs.nixlore.dev>
In-Reply-To: <299647.rc1606224678@nixpkgs.nixlore.dev>
References: <299647@nixpkgs.nixlore.dev> <299647.rc1606224678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299647#discussion_r1607310932
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/gettext/package.nix b/pkgs/by-name/ge/gettext/package.nix
> @@ -0,0 +1,125 @@
> [...]
> +    # fix reproducibile output, in particular in the grub2 build
> +    # https://savannah.gnu.org/bugs/index.php?59658
> +    ./002-msginit-do-not-use-pot-creation-date.patch
> +  ]
> +  ++ lib.optionals enableCoreServices [
> +    # prevent infinite recursion for the darwin stdenv
> +    ./003-revert-avoid-crash-on-macos-14.patch
> +  ];

After rebuilding the stdenv with this change, there is one downside. It requires adding CoreServices and its propagated inputs the Darwin stdenv’s `allowedRequisites`, which differ depending on the SDK.

Is it possible to add a `dev` output to gettext, so CoreServices is propagated from it instead of `out`?

I used the following (with CoreServices as a regular build input) to successfully rebuild the Darwin stdenv. libpsl is an example of a package that needs CoreServices propagated to it. It also built successfully.

I also split the hook into two hooks. The one copied into `$out` sets up `GETTEXTDATADIRS` while the other ensures that `libintl` is linked.

```nix
  # Two setup hooks are needed. One is for making sure gettext can find its data files at runtime, and the other
  # is to make sure `libintl` is linked even on non-glibc targets. This is the latter hook. The other is below.
  setupHooks = [
    ../../../build-support/setup-hooks/role.bash
    ./gettext-setup-hook-dev.sh
  ];

  postInstall = ''
    mkdir -p "$out/nix-support"
    cat ${../../../build-support/setup-hooks/role.bash} ${./gettext-setup-hook.sh} > "$out/nix-support/setup-hook"
  '';
```

Edit: `CoreServices` needs to be in `propagatedBuildInputs` for it to be picked up by `overrideSDK`. Otherwise, anything that needs a non-default SDK and uses gettext won’t build (e.g., Wine).
