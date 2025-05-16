From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] udevCheckHook: init
Date: Fri, 16 May 2025 13:54:59 +0000
Message-ID: <407629.rc2093102684@nixpkgs.nixlore.dev>
In-Reply-To: <407629.patch.b3bdbf48063b@nixpkgs.nixlore.dev>
References: <407629@nixpkgs.nixlore.dev> <407629.patch.b3bdbf48063b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407629#discussion_r2093102684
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

The files in packages typically live in libdir: https://www.freedesktop.org/software/systemd/man/latest/udev.html#Rules%20Files
