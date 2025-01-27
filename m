From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/7]_apple-sdk.privateFrameworksHook:_drop;_apple-sd?= =?utf-8?q?k:_don=E2=80=99t_bundle_various_bintools?=
Date: Mon, 27 Jan 2025 12:44:39 +0000
Message-ID: <377168.rc1930470479@nixpkgs.nixlore.dev>
In-Reply-To: <377168.rc1930444825@nixpkgs.nixlore.dev>
References: <377168@nixpkgs.nixlore.dev> <377168.rc1930444825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377168#discussion_r1930470479
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-source-releases/diskdev_cmds/meson.build.in b/pkgs/os-specific/darwin/apple-source-releases/diskdev_cmds/meson.build.in
> @@ -8,7 +8,6 @@ project('diskdev_cmds', 'c', 'objc', version : '@version@')
>  # Dependencies
>  cc = meson.get_compiler('c')
>  
> -apfs = dependency('appleframeworks', modules : 'APFS')

It doesn’t seem to link any symbols, and apparently doesn’t even need anything from the headers:
https://github.com/NixOS/nixpkgs/blob/7994dc3c35ca1815902ec868b96036261725b865/pkgs/os-specific/darwin/apple-source-releases/diskdev_cmds/package.nix#L31-L33
As far as I can tell from the source, all the direct APFS API calls are guarded behind iOS conditionals. No point doing the private framework linking dance for programs that don’t use them. We could probably even just add the appropriate `#if`s to their `#include`s instead.
