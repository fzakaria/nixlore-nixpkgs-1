From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] prometheus-restic-exporter: init at 1.4.0
Date: Tue, 28 Nov 2023 16:33:09 +0000
Message-ID: <270475.rc1408057838@nixpkgs.nixlore.dev>
In-Reply-To: <270475.patch.da91e4d75b1c@nixpkgs.nixlore.dev>
References: <270475@nixpkgs.nixlore.dev> <270475.patch.da91e4d75b1c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270475#discussion_r1408057838
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/prometheus-exporters.nix b/nixos/tests/prometheus-exporters.nix
> @@ -1172,6 +1172,39 @@ let
>        '';
>      };
>  
> +    restic =
> +      let
> +        repository = "rest:http://127.0.0.1:8000";
> +        passwordFile = "${pkgs.writeText "restic-test-password" "test-password"}";

```suggestion
        passwordFile = pkgs.writeText "restic-test-password" "test-password";
```
