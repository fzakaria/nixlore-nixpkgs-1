From: "phodina" <phodina@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oakctl: init at 0.2.12
Date: Sun, 04 May 2025 09:10:06 +0000
Message-ID: <403889.rc2072563395@nixpkgs.nixlore.dev>
In-Reply-To: <403889.rc2072562699@nixpkgs.nixlore.dev>
References: <403889@nixpkgs.nixlore.dev> <403889.rc2072562699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403889#discussion_r2072563395
X-GitHub-Login: phodina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/oa/oakctl/package.nix b/pkgs/by-name/oa/oakctl/package.nix
> @@ -0,0 +1,74 @@
> [...]
> +
> +  doInstallCheck = true;
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +  versionCheckProgramArg = [ "version" ];
> +
> +  nativeBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [ autoPatchelfHook ];
> +
> +  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [ libgcc ];

Nope, that's needed.

```
automatically fixing dependencies for ELF files
{'add_existing': True,
 'append_rpaths': [],
 'extra_args': [],
 'ignore_missing': [],
 'keep_libc': False,
 'libs': [PosixPath('/nix/store/asddzsnpw5s1b97mp98ma866r7572r1c-auto-patchelf-hook/lib'),
          PosixPath('/nix/store/cfykbaxf30y66h3nzwq8d5pg4zd4s5hi-auto-patchelf-0-unstable-2024-08-14/lib'),
          PosixPath('/nix/store/n6a48h70jhwqc4x09kqbbfqsgjhw3ljc-binutils-wrapper-2.44/lib'),
          PosixPath('/nix/store/bx6flpzk0dcs04ncsxxcgg849xaf93z6-version-check-hook/lib'),
          PosixPath('/nix/store/s2bpzn6i8v4873a7jp9m8jwwj99ylq0h-patchelf-0.15.0/lib'),
          PosixPath('/nix/store/pkf68vwilcyja8wq4y7ygv3qn4dfgcri-update-autotools-gnu-config-scripts-hook/lib'),
          PosixPath('/nix/store/jjhw2phnaip4kg0qjas3x3fsaifi8y0w-no-broken-symlinks.sh/lib'),
          PosixPath('/nix/store/h9lc1dpi14z7is86ffhl3ld569138595-audit-tmpdir.sh/lib'),
          PosixPath('/nix/store/m54bmrhj6fqz8nds5zcj97w9s9bckc9v-compress-man-pages.sh/lib'),
          PosixPath('/nix/store/wgrbkkaldkrlrni33ccvm3b6vbxzb656-make-symlinks-relative.sh/lib'),
          PosixPath('/nix/store/5yzw0vhkyszf2d179m0qfkgxmp5wjjx4-move-docs.sh/lib'),
          PosixPath('/nix/store/fyaryjvghbkpfnsyw97hb3lyb37s1pd6-move-lib64.sh/lib'),
          PosixPath('/nix/store/kd4xwxjpjxi71jkm6ka0np72if9rm3y0-move-sbin.sh/lib'),
          PosixPath('/nix/store/pag6l61paj1dc9sv15l7bm5c17xn5kyk-move-systemd-user-units.sh/lib'),
          PosixPath('/nix/store/cmzya9irvxzlkh7lfy6i82gbp0saxqj3-multiple-outputs.sh/lib'),
          PosixPath('/nix/store/hxv896faph0rqxjq2ycxpcrbnngc95sz-patch-shebangs.sh/lib'),
          PosixPath('/nix/store/cickvswrvann041nqxb0rxilc46svw1n-prune-libtool-files.sh/lib'),
          PosixPath('/nix/store/xyff06pkhki3qy1ls77w10s0v79c9il0-reproducible-builds.sh/lib'),
          PosixPath('/nix/store/z7k98578dfzi6l3hsvbivzm7hfqlk0zc-set-source-date-epoch-to-latest.sh/lib'),
          PosixPath('/nix/store/pilsssjjdxvdphlg2h19p0bfx5q0jzkn-strip.sh/lib'),
          PosixPath('/nix/store/f0m6caffiykyvsjim9376a3hx2yj2ghj-gcc-wrapper-14.2.1.20250322/lib'),
          PosixPath('/nix/store/i74bzbaq6i1bgy9frznv9n21b2z77nyd-binutils-wrapper-2.44/lib'),
          PosixPath('/nix/store/asddzsnpw5s1b97mp98ma866r7572r1c-auto-patchelf-hook/lib'),
          PosixPath('/nix/store/cfykbaxf30y66h3nzwq8d5pg4zd4s5hi-auto-patchelf-0-unstable-2024-08-14/lib'),
          PosixPath('/nix/store/n6a48h70jhwqc4x09kqbbfqsgjhw3ljc-binutils-wrapper-2.44/lib'),
          PosixPath('/nix/store/bx6flpzk0dcs04ncsxxcgg849xaf93z6-version-check-hook/lib'),
          PosixPath('/nix/store/s2bpzn6i8v4873a7jp9m8jwwj99ylq0h-patchelf-0.15.0/lib'),
          PosixPath('/nix/store/pkf68vwilcyja8wq4y7ygv3qn4dfgcri-update-autotools-gnu-config-scripts-hook/lib'),
          PosixPath('/nix/store/jjhw2phnaip4kg0qjas3x3fsaifi8y0w-no-broken-symlinks.sh/lib'),
          PosixPath('/nix/store/h9lc1dpi14z7is86ffhl3ld569138595-audit-tmpdir.sh/lib'),
          PosixPath('/nix/store/m54bmrhj6fqz8nds5zcj97w9s9bckc9v-compress-man-pages.sh/lib'),
          PosixPath('/nix/store/wgrbkkaldkrlrni33ccvm3b6vbxzb656-make-symlinks-relative.sh/lib'),
          PosixPath('/nix/store/5yzw0vhkyszf2d179m0qfkgxmp5wjjx4-move-docs.sh/lib'),
          PosixPath('/nix/store/fyaryjvghbkpfnsyw97hb3lyb37s1pd6-move-lib64.sh/lib'),
          PosixPath('/nix/store/kd4xwxjpjxi71jkm6ka0np72if9rm3y0-move-sbin.sh/lib'),
          PosixPath('/nix/store/pag6l61paj1dc9sv15l7bm5c17xn5kyk-move-systemd-user-units.sh/lib'),
          PosixPath('/nix/store/cmzya9irvxzlkh7lfy6i82gbp0saxqj3-multiple-outputs.sh/lib'),
          PosixPath('/nix/store/hxv896faph0rqxjq2ycxpcrbnngc95sz-patch-shebangs.sh/lib'),
          PosixPath('/nix/store/cickvswrvann041nqxb0rxilc46svw1n-prune-libtool-files.sh/lib'),
          PosixPath('/nix/store/xyff06pkhki3qy1ls77w10s0v79c9il0-reproducible-builds.sh/lib'),
          PosixPath('/nix/store/z7k98578dfzi6l3hsvbivzm7hfqlk0zc-set-source-date-epoch-to-latest.sh/lib'),
          PosixPath('/nix/store/pilsssjjdxvdphlg2h19p0bfx5q0jzkn-strip.sh/lib'),
          PosixPath('/nix/store/f0m6caffiykyvsjim9376a3hx2yj2ghj-gcc-wrapper-14.2.1.20250322/lib'),
          PosixPath('/nix/store/i74bzbaq6i1bgy9frznv9n21b2z77nyd-binutils-wrapper-2.44/lib')],
 'paths': [PosixPath('/nix/store/n8kbyxrzy687bvma2r62iwnvbdbxjjgs-oakctl-0.2.12')],
 'recursive': True,
 'runtime_dependencies': []}
setting interpreter of /nix/store/n8kbyxrzy687bvma2r62iwnvbdbxjjgs-oakctl-0.2.12/bin/oakctl
searching for dependencies of /nix/store/n8kbyxrzy687bvma2r62iwnvbdbxjjgs-oakctl-0.2.12/bin/oakctl
    libgcc_s.so.1 -> not found!
auto-patchelf: 1 dependencies could not be satisfied
error: auto-patchelf could not satisfy dependency libgcc_s.so.1 wanted by /nix/store/n8kbyxrzy687bvma2r62iwnvbdbxjjgs-oakctl-0.2.12/bin/oakctl
auto-patchelf failed to find all the required dependencies.
Add the missing dependencies to --libs or use `--ignore-missing="foo.so.1 bar.so etc.so"`.
```
