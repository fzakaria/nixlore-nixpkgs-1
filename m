From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] microsocks: init at 1.0.4
Date: Mon, 25 Mar 2024 19:22:02 +0000
Message-ID: <296852.rc1538121539@nixpkgs.nixlore.dev>
In-Reply-To: <296852.patch.cef226e55339@nixpkgs.nixlore.dev>
References: <296852@nixpkgs.nixlore.dev> <296852.patch.cef226e55339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296852#discussion_r1538121539
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/microsocks.nix b/nixos/modules/services/networking/microsocks.nix
> @@ -0,0 +1,140 @@
> [...]
> +        NoNewPrivileges = true;
> +        ProtectSystem = "strict";
> +        ProtectHome = true;
> +        ProtectKernelModules = true;
> +        ProtectKernelTunables = true;
> +        PrivateDevices = true;
> +        RestrictSUIDSGID = true;
> +        RestrictNamespaces = ["uts" "ipc" "pid" "user" "cgroup"];

```suggestion
        RestrictNamespaces = [ "uts" "ipc" "pid" "user" "cgroup" ];
```
As always, add spaces in `[` and `]`.

Also whenever possible, default to alphabetically ordering items in lists and attrs.

Exception is, `meta.broken` is always last to avoid git conflicts. (It's a field that changes more often.)

I wish we had a (working) linter / formatter or RFC to set this in stone. Currently it is debatable. I hate having to give back such feedback. I'm just parroting what I was told when I first got here. Both ways feels wrong. But I'm in favor of **consistency**, having a single way of doing these things. Whatever the way. Currently the most used pattern is what I'm telling you. AFAIK.
