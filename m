From: "jtbx" <jtbx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprland-monitor-attached: init at 0.1.5
Date: Fri, 26 Jan 2024 07:51:35 +0000
Message-ID: <283262.rc1467318985@nixpkgs.nixlore.dev>
In-Reply-To: <283262.patch.49922ef2999d@nixpkgs.nixlore.dev>
References: <283262@nixpkgs.nixlore.dev> <283262.patch.49922ef2999d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283262#discussion_r1467318985
X-GitHub-Login: jtbx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyprland-monitor-attached/package.nix b/pkgs/by-name/hy/hyprland-monitor-attached/package.nix
> @@ -0,0 +1,24 @@
> +{ rustPlatform, fetchFromGitHub, lib }:
> +
> +rustPlatform.buildRustPackage rec {

I think you should use the `finalAttrs` pattern here instead of `rec`, it allows for more effective overriding.
See https://nixos.org/manual/nixpkgs/unstable/#mkderivation-recursive-attributes
