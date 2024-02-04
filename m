From: "Tom-Hubrecht" <Tom-Hubrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/bupstash: init module
Date: Sun, 04 Feb 2024 16:48:41 +0000
Message-ID: <276866.rc1477368101@nixpkgs.nixlore.dev>
In-Reply-To: <276866.rc1476795720@nixpkgs.nixlore.dev>
References: <276866@nixpkgs.nixlore.dev> <276866.rc1476795720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276866#discussion_r1477368101
X-GitHub-Login: Tom-Hubrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/bupstash.nix b/nixos/modules/services/backup/bupstash.nix
> @@ -0,0 +1,666 @@
> [...]
> +          StateDirectory = "bupstash";
> +          Type = "oneshot";
> +          WorkingDirectory = "/var/lib/bupstash";
> +        };
> +      };
> +
> +      "bupstash-${name}-posthook" = mkMerge [
> +        (mkIf (job.postHook != "") {

The reference for this is https://github.com/NixOS/nixpkgs/blob/nixos-23.11/nixos/lib/systemd-unit-options.nix#L392 so nixpkgs already considers that the empty strings means no script.
