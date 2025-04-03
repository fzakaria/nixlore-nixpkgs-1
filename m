From: "commiterate" <commiterate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests/fluent-bit: add regression test for #395128
Date: Thu, 03 Apr 2025 17:06:36 +0000
Message-ID: <395625.rc2027427337@nixpkgs.nixlore.dev>
In-Reply-To: <395625.patch.145cc7ff23c1@nixpkgs.nixlore.dev>
References: <395625@nixpkgs.nixlore.dev> <395625.patch.145cc7ff23c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395625#discussion_r2027427337
X-GitHub-Login: commiterate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/fluent-bit.nix b/nixos/tests/fluent-bit.nix
> @@ -28,12 +28,30 @@ import ./make-test-python.nix (
>          };
>  
>          systemd.services.fluent-bit.serviceConfig.LogsDirectory = "fluent-bit";
> +
> +        systemd.services.fluent-bit-regression-395128 = {
> +          serviceConfig.Type = "oneshot";
> +          serviceConfig.RemainAfterExit = true;

```suggestion
          serviceConfig = {
            Type = "oneshot";
            RemainAfterExit = true;
          };
```
