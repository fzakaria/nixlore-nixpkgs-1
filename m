From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wrapFirefox: make `makeWrapperArgs` overridable
Date: Sun, 19 Jan 2025 13:55:57 +0000
Message-ID: <374270.rc1921560967@nixpkgs.nixlore.dev>
In-Reply-To: <374270.patch.6f10797ac262@nixpkgs.nixlore.dev>
References: <374270@nixpkgs.nixlore.dev> <374270.patch.6f10797ac262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374270#discussion_r1921560967
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/wrapper.nix b/pkgs/applications/networking/browsers/firefox/wrapper.nix
> @@ -245,6 +246,62 @@ let
> [...]
> +
> +      ] ++ lib.optionals (!hasMozSystemDirPatch && allNativeMessagingHosts != [ ]) [
> +        "--run"
> +        ''mkdir -p ''${MOZ_HOME:-~/.mozilla}/native-messaging-hosts''
> +
> +      ] ++ lib.optionals (!hasMozSystemDirPatch) (lib.concatMap (ext: [
> +        "--run"
> +        ''ln -sfLt ''${MOZ_HOME:-~/.mozilla}/native-messaging-hosts ${ext}/lib/mozilla/native-messaging-hosts/*''

This and the `--run` above does not correctly escape/quote the command to run. If there are any native messaging hosts, the build of the wrapper fails:

```
error: builder for '/nix/store/dk194z1a1q94z56wir1y45gg1q09h5ch-librewolf-134.0.1-1.drv' failed with exit code 1;
       last 9 log lines:
       > structuredAttrs is enabled
       >
       > Builder called die: makeWrapper doesn't understand the arg -p
       > Backtrace:
       > 185 makeShellWrapper /nix/store/9cdcy8k4zp8zm03kpqf49xghfk1c451l-make-shell-wrapper-hook/nix-support/setup-hook
       > 37 makeWrapper /nix/store/9cdcy8k4zp8zm03kpqf49xghfk1c451l-make-shell-wrapper-hook/nix-support/setup-hook
       > 1818 genericBuild /nix/store/d0gfdcag8bxzvg7ww4s7px4lf8sxisyx-stdenv-linux/setup
       > 4 main /nix/store/v6x3cs394jgqfbi0a42pam708flxaphh-default-builder.sh
       >
       For full logs, run 'nix log /nix/store/dk194z1a1q94z56wir1y45gg1q09h5ch-librewolf-134.0.1-1.drv'.
```
