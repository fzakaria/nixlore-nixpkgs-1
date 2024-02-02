From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/bupstash: init module
Date: Fri, 02 Feb 2024 22:14:05 +0000
Message-ID: <276866.rc1476795720@nixpkgs.nixlore.dev>
In-Reply-To: <276866.patch.71cd2b435e6a@nixpkgs.nixlore.dev>
References: <276866@nixpkgs.nixlore.dev> <276866.patch.71cd2b435e6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276866#discussion_r1476795720
X-GitHub-Login: piegamesde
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

I feel icky about using the empty string as "no hook" value. Would this even work when setting the hook to `null`? Generally, I think that it would be preferable to check for the presence of a hook against `null`
