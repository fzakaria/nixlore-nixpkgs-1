From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] electron-{bin,source,chromedriver}_36: init at 36.1.0
Date: Thu, 01 May 2025 13:32:00 +0000
Message-ID: <403291.rc2070273477@nixpkgs.nixlore.dev>
In-Reply-To: <403291.patch.0385425d2480@nixpkgs.nixlore.dev>
References: <403291@nixpkgs.nixlore.dev> <403291.patch.0385425d2480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403291#discussion_r2070273477
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/electron/common.nix b/pkgs/development/tools/electron/common.nix
> @@ -104,7 +104,9 @@ in
>        echo 'checkout_android = false' >> build/config/gclient_args.gni
>        echo 'checkout_android_prebuilts_build_tools = false' >> build/config/gclient_args.gni
>        echo 'checkout_android_native_support = false' >> build/config/gclient_args.gni
> +      echo 'checkout_glic_e2e_tests = false' >> build/config/gclient_args.gni

I assume these new args cause rebuilds for other electron versions.

Hopefully they are NOOPs for older versions.

We could also refactor this entire logic so that the key-value pairs which should be appended to gclient_args.gni are constructed on the nix side. That way we could easily make some KVPs conditional on the version.

Just sharing some ideas for later.
