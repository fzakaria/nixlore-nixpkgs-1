From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hatsu: init module
Date: Mon, 30 Sep 2024 16:27:39 +0000
Message-ID: <345102.rc1781431657@nixpkgs.nixlore.dev>
In-Reply-To: <345102.patch.2f15b523d9b9@nixpkgs.nixlore.dev>
References: <345102@nixpkgs.nixlore.dev> <345102.patch.2f15b523d9b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345102#discussion_r1781431657
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/hatsu.nix b/nixos/modules/services/web-apps/hatsu.nix
> @@ -0,0 +1,97 @@
> [...]
> +
> +      serviceConfig = {
> +        DynamicUser = true;
> +        ExecStart = "${lib.getExe cfg.package}";
> +        Restart = "on-failure";
> +        StateDirectory = "hatsu";
> +        Type = "simple";
> +        WorkingDirectory = "/var/lib/hatsu";

```suggestion
        WorkingDirectory = "%S/hatsu";
```
