From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo-tauri.hook: disable bundle updater; remove redundant patches
Date: Sun, 20 Apr 2025 22:13:31 +0000
Message-ID: <389107.rc2051820043@nixpkgs.nixlore.dev>
In-Reply-To: <389107.patch.7ebd630eec16@nixpkgs.nixlore.dev>
References: <389107@nixpkgs.nixlore.dev> <389107.patch.7ebd630eec16@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389107#discussion_r2051820043
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/readest/package.nix b/pkgs/by-name/re/readest/package.nix
> @@ -55,7 +55,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      substituteInPlace src-tauri/Cargo.toml \
>        --replace-fail '"devtools"' '"devtools", "rustls-tls"'
>      substituteInPlace src-tauri/tauri.conf.json \
> -      --replace-fail '"createUpdaterArtifacts": true' '"createUpdaterArtifacts": false' \

The hook from this PR won't work for readest, because the [tauri.conf.json](https://github.com/readest/readest/blob/38e24da96882b9bbab021d9eb2d5913902436d80/apps/readest-app/src-tauri/tauri.conf.json) file is not stored in the `cargoRoot` directory.
