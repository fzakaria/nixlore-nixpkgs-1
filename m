From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/libreddit: Don't hard code binary name in `ExecStart`
Date: Sun, 31 Mar 2024 16:51:15 +0000
Message-ID: <300463.rc1545735403@nixpkgs.nixlore.dev>
In-Reply-To: <300463.patch.90e5e88c74f8@nixpkgs.nixlore.dev>
References: <300463@nixpkgs.nixlore.dev> <300463.patch.90e5e88c74f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300463#discussion_r1545735403
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/libreddit.nix b/nixos/modules/services/misc/libreddit.nix
> @@ -47,7 +47,7 @@ in
>          after = [ "network.target" ];
>          serviceConfig = {
>            DynamicUser = true;
> -          ExecStart = "${cfg.package}/bin/libreddit ${args}";
> +          ExecStart = "${lib.meta.getExe cfg.package} ${args}";

```suggestion
          ExecStart = "${lib.getExe cfg.package} ${args}";
```
