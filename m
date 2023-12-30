From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linux: avoid re-adding unsupported kernel branches (4.14) in this case in updater scripts
Date: Sat, 30 Dec 2023 14:14:34 +0000
Message-ID: <277708.rc1438611237@nixpkgs.nixlore.dev>
In-Reply-To: <277708.patch.76d763eeb922@nixpkgs.nixlore.dev>
References: <277708@nixpkgs.nixlore.dev> <277708.patch.76d763eeb922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277708#discussion_r1438611237
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/update-mainline.py b/pkgs/os-specific/linux/kernel/update-mainline.py
> @@ -80,6 +81,26 @@ def get_hash(kernel: KernelRelease):
>      return f"sha256:{hash}"
>  
>  
> +def get_oldest_branch() -> List[int]:
> +    with open(VERSIONS_FILE) as f:
> +        components = list(map(
> +            int,
> +            sorted(json.loads(f.read()).keys())[0].split('.')

Same here.
