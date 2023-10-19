From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] NixOS Integration Tests on macOS: Remove some obstacles (ulimit, requiredSystemFeatures)
Date: Thu, 19 Oct 2023 12:32:08 +0000
Message-ID: <261694.rc1365448453@nixpkgs.nixlore.dev>
In-Reply-To: <261694.patch.65b520171041@nixpkgs.nixlore.dev>
References: <261694@nixpkgs.nixlore.dev> <261694.patch.65b520171041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261694#discussion_r1365448453
X-GitHub-Login: roberth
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

Maybe this could be automated in the testing modules instead? That way we'd have one place where this is implemented and documented (ie also for the `nixosTests` attribute, which doesn't use this entrypoint, and I'm not sure whether it should).
