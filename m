From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] udevCheckHook: init
Date: Fri, 16 May 2025 14:19:39 +0000
Message-ID: <407629.rc2093147303@nixpkgs.nixlore.dev>
In-Reply-To: <407629.rc2093102684@nixpkgs.nixlore.dev>
References: <407629@nixpkgs.nixlore.dev> <407629.rc2093102684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407629#discussion_r2093147303
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ud/udevCheckHook/hook.sh b/pkgs/by-name/ud/udevCheckHook/hook.sh
> @@ -0,0 +1,18 @@
> +udevCheckHook() {
> +    runHook preUdevCheck
> +    echo Executing udevCheckPhase
> +
> +    for output in $(getAllOutputNames); do
> +        if [ -d "${!output}/etc/udev/rules.d" ]; then

Though unless this is ensured on package basis (e.g. in https://github.com/NixOS/nixpkgs/blob/5ddf398c7d67e8f7035fb1e0d2def15fdc8d67fb/pkgs/build-support/setup-hooks/multiple-outputs.sh#L166), you probably still want to check all outputs.

For example, if the package has `out` and `lib` outputs, and the project uses `libdir` variable to install the files, they will end up in `lib` output while `outputBin` will point to `out`.

Though such packages need to be passed to `services.udev.packages` with explicit output for `[lib.getOutput](https://github.com/NixOS/nixpkgs/blob/030e0581bbd5330f83f221259e1a2aa27acf58a0/lib/attrsets.nix#L1746) "bin"` to find them.
