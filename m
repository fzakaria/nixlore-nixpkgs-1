From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: merge unit options as lists when at least one value is a list
Date: Sat, 24 Feb 2024 13:16:07 +0000
Message-ID: <290946.rc1501460651@nixpkgs.nixlore.dev>
In-Reply-To: <290946.rc1501235186@nixpkgs.nixlore.dev>
References: <290946@nixpkgs.nixlore.dev> <290946.rc1501235186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290946#discussion_r1501460651
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/systemd.nix b/nixos/tests/systemd.nix
> @@ -49,6 +49,25 @@ import ./make-test-python.nix ({ pkgs, ... }: {
> [...]
> +        test -d /var/lib/test-options-merging/bar
> +      '';
> +      serviceConfig = lib.mkMerge [
> +        {
> +          Type = "oneshot";
> +          RemainAfterExit = true;
> +        }
> +        # Merging must lift non-list values to a list if at least of them is a list.

Right, I've added a test for a merge conflict. In the same file `nixos/tests/systemd.nix` though.
