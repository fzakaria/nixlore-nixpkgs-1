From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gamescope: 3.15.5 -> 3.15.9
Date: Wed, 11 Sep 2024 19:11:50 +0000
Message-ID: <341148.rc1755421259@nixpkgs.nixlore.dev>
In-Reply-To: <341148.patch.8d7af7c14d9c@nixpkgs.nixlore.dev>
References: <341148@nixpkgs.nixlore.dev> <341148.patch.8d7af7c14d9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341148#discussion_r1755421259
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ga/gamescope/package.nix b/pkgs/by-name/ga/gamescope/package.nix
> @@ -98,6 +99,9 @@ stdenv.mkDerivation (finalAttrs: {
>      edid-decode
>      # For OpenVR
>      cmake
> +
> +    # calls git describe to encode its own version into the build
> +    (writeShellScriptBin "git" "echo ${finalAttrs.version}")

:rofl: also not hard to:

```
substituteInPlace src/meson.build \
          --replace-fail "'git', 'describe', '--always', '--tags', '--dirty=+'" "'echo', '${finalAttrs.version}'"
```
