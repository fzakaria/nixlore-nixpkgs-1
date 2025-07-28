From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] linux-pam: 1.6.1 -> 1.7.1
Date: Mon, 28 Jul 2025 12:22:48 +0000
Message-ID: <418255.rc2236181557@nixpkgs.nixlore.dev>
In-Reply-To: <418255.patch.0afdb39253be@nixpkgs.nixlore.dev>
References: <418255@nixpkgs.nixlore.dev> <418255.patch.0afdb39253be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418255#discussion_r2236181557
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -205,6 +205,8 @@ let
>    #  $ curl -s https://api.github.com/repos/systemd/systemd/releases/latest | \
>    #     jq '.created_at|strptime("%Y-%m-%dT%H:%M:%SZ")|mktime'
>    releaseTimestamp = "1734643670";
> +
> +  kbd' = if withPam then kbd else kbd.override { withVlock = false; };

```suggestion
  kbd' = kbd.override { withVlock = !withPam; };
```
