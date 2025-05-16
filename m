From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] udevCheckHook: init
Date: Fri, 16 May 2025 14:25:19 +0000
Message-ID: <407629.rc2093157649@nixpkgs.nixlore.dev>
In-Reply-To: <407629.rc2093102684@nixpkgs.nixlore.dev>
References: <407629@nixpkgs.nixlore.dev> <407629.rc2093102684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407629#discussion_r2093157649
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

Actually, I am not even sure why the module is looking to `bin` output in the first place. I would expect it in `out` output if:

If package has daemon and `bindir` programs in separate outputs, they should be in `out` and `bin` respectively, and in that case I would expect the udev files in `out` output.

**Edit:** Looks like it has been discussed on the commit that introduced the `getBin` https://github.com/NixOS/nixpkgs/commit/cd5dd9f82e141a4d7f570bf483ee5e278b188480 and a [PR was opened](https://github.com/NixOS/nixpkgs/pull/93006) but it fizzled out.
