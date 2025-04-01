From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_gupnp-igd:_1.2.0_=E2=86=92_1.6.0;_gupnp-igd:_re?= =?utf-8?q?factor;_libnice:_refactor_and_switch_to_gupnp-igd=5F1=5F6?=
Date: Tue, 01 Apr 2025 18:34:11 +0000
Message-ID: <395063.rc2023483732@nixpkgs.nixlore.dev>
In-Reply-To: <395063.patch.75402017233e@nixpkgs.nixlore.dev>
References: <395063@nixpkgs.nixlore.dev> <395063.patch.75402017233e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395063#discussion_r2023483732
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libnice/package.nix b/pkgs/by-name/li/libnice/package.nix
> @@ -29,18 +28,18 @@ stdenv.mkDerivation rec {
> [...]
>      # Fix generating data
>      # Note: upstream is not willing to merge our fix
>      # https://gitlab.freedesktop.org/libnice/libnice/merge_requests/35#note_98871
> -    (fetchpatch {
> -      url = "https://gitlab.freedesktop.org/libnice/libnice/commit/d470c4bf4f2449f7842df26ca1ce1efb63452bc6.patch";
> -      sha256 = "0z74vizf92flfw1m83p7yz824vfykmnm0xbnk748bnnyq186i6mg";
> -    })
> +    ./meson-fixes-for-nix.patch

Oops, looks like I was fetching unmerged patch as well. Thankfully, it is not needed nowadays thanks to improvements in Meson.
