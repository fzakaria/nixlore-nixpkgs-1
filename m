From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/bupstash: init module
Date: Fri, 02 Feb 2024 22:22:27 +0000
Message-ID: <276866.rc1476802248@nixpkgs.nixlore.dev>
In-Reply-To: <276866.patch.71cd2b435e6a@nixpkgs.nixlore.dev>
References: <276866@nixpkgs.nixlore.dev> <276866.patch.71cd2b435e6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276866#discussion_r1476802248
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/bupstash.nix b/nixos/modules/services/backup/bupstash.nix
> @@ -0,0 +1,666 @@
> [...]
> +          RemainAfterExit = true;
> +          StateDirectory = "bupstash";
> +          Type = "oneshot";
> +          WorkingDirectory = "/var/lib/bupstash";
> +        };
> +      };
> +
> +      "bupstash-${name}-posthook" = mkMerge [

This code bit a bit confusing to read, although I agree that it is not an easy problem. The confusing bit is that both elements within the `mkMerge` are mutually exclusive yet not complementary. Also, they contain a lot of shared code. It might be worth a try to move the `mkIf`s downard into the service declaration fields which require it, and thus merge/deduplicate both.
