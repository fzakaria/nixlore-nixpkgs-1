From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] livebook: add systemd user service and test
Date: Tue, 24 Oct 2023 20:16:51 +0000
Message-ID: <263188.rc1370766336@nixpkgs.nixlore.dev>
In-Reply-To: <263188.patch.f1ec9a31bbb1@nixpkgs.nixlore.dev>
References: <263188@nixpkgs.nixlore.dev> <263188.patch.f1ec9a31bbb1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263188#discussion_r1370766336
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/livebook-service.nix b/nixos/tests/livebook-service.nix
> @@ -0,0 +1,37 @@
> [...]
> +  name = "livebook-service";
> +
> +  nodes = {
> +    machine = { config, pkgs, ... }: {
> +      users.users.alice = {
> +        isNormalUser = true;
> +        uid = 1000;
> +      };

There is this neat file that you can import to make the alice user.

```suggestion
      imports = [ ./common/user-account.nix ];
```
