From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libuv: work around test breaks on macOS < 10.15
Date: Mon, 22 Jan 2024 02:57:39 +0000
Message-ID: <281948.rc1461303570@nixpkgs.nixlore.dev>
In-Reply-To: <281948.patch.a1438ae600fb@nixpkgs.nixlore.dev>
References: <281948@nixpkgs.nixlore.dev> <281948.patch.a1438ae600fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281948#discussion_r1461303570
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libuv/default.nix b/pkgs/development/libraries/libuv/default.nix
> @@ -69,6 +69,8 @@ stdenv.mkDerivation (finalAttrs: {
>          "fs_event_watch_dir_recursive" "fs_event_watch_file"
>          "fs_event_watch_file_current_dir" "fs_event_watch_file_exact_path"
>          "process_priority" "udp_create_early_bad_bind"
> +        # fail on macos < 10.15 (starting in libuv 1.47.0)
> +        "fs_write_alotof_bufs_with_offset" "fs_write_multiple_bufs" "fs_read_bufs"

Can these be disabled only on x86_64-darwin? The oldest version supported on aarch64-darwin is 11.0, which is new enough for libuv.
