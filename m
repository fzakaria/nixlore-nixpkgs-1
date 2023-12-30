From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linux: avoid re-adding unsupported kernel branches (4.14) in this case in updater scripts
Date: Sat, 30 Dec 2023 14:14:08 +0000
Message-ID: <277708.rc1438611146@nixpkgs.nixlore.dev>
In-Reply-To: <277708.patch.af7fc05959a5@nixpkgs.nixlore.dev>
References: <277708@nixpkgs.nixlore.dev> <277708.patch.af7fc05959a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277708#discussion_r1438611146
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/hardened/update.py b/pkgs/os-specific/linux/kernel/hardened/update.py
> @@ -39,6 +39,16 @@
>  })
>  
>  
> +def read_min_kernel_branch():
> +    with open(NIXPKGS_KERNEL_PATH / "kernels-org.json") as f:
> +        components = list(map(
> +            int,
> +            sorted(json.loads(f.read()).keys())[0].split('.')

Can do `[int(x) for x in ...]` and `json.load(f)` here for readability. Also maybe use `packaging.Version` to parse the version specifiers? Not sure if it's worth the dependency, this line just scares me.
