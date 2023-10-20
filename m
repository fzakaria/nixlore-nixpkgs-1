From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] NixOS Integration Tests on macOS: Remove some obstacles (ulimit, requiredSystemFeatures)
Date: Fri, 20 Oct 2023 12:45:39 +0000
Message-ID: <261694.rc1366926766@nixpkgs.nixlore.dev>
In-Reply-To: <261694.rc1365448453@nixpkgs.nixlore.dev>
References: <261694@nixpkgs.nixlore.dev> <261694.rc1365448453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261694#discussion_r1366926766
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/testers/default.nix b/pkgs/build-support/testers/default.nix
> @@ -97,17 +97,23 @@
> [...]
>          nixos.runTest {
>            _file = "pkgs.runNixOSTest implementation";
>            imports = [
>              (lib.setDefaultModuleLocation "the argument that was passed to pkgs.runNixOSTest" testModule)
>            ];
>            hostPkgs = pkgs;
> -          node.pkgs = pkgs;
> +          node.pkgs = guestPkgs;

hm not sure, i was just using it as is, didn't realize that one would consider this bad usage. Similarly, from reading your comment i don't really understand how to approach this.
