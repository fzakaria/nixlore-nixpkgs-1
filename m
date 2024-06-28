From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] gradle: add setup hook
Date: Fri, 28 Jun 2024 11:38:32 +0000
Message-ID: <272380.rc1658587789@nixpkgs.nixlore.dev>
In-Reply-To: <272380.rc1653252510@nixpkgs.nixlore.dev>
References: <272380@nixpkgs.nixlore.dev> <272380.rc1653252510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272380#discussion_r1658587789
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/gradle/update-deps.nix b/pkgs/build-support/gradle/update-deps.nix
> @@ -0,0 +1,154 @@
> [...]
> +  popd
> +  ${preBuildNoSandbox}
> +  # nsjail isn't necessary, it's only used to prevent messy build scripts from touching ~
> +  ${nsjail}/bin/nsjail \
> +    -N --keep_caps --chroot / --disable_rlimits \
> +    -T /home -T /root -R ${path} \
> +    ${lib.escapeShellArgs (map (x: "-E${x}") keep)} \
> +    -E NIX_PATH=nixpkgs=${path} \

`toString` is not guaranteed to produce a path in the store, so an unconditional `toString` only works for flakes, and even that might change.

Here's my attempt to fix `pkgs.path`:
- https://github.com/NixOS/nixpkgs/pull/153594

It's complicated, and the problems we hit there will hit this too.

Do we really need to access Nixpkgs here?
