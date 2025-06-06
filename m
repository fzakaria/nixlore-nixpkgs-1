From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/refind: init module
Date: Fri, 06 Jun 2025 06:09:10 +0000
Message-ID: <414394.rc2131569255@nixpkgs.nixlore.dev>
In-Reply-To: <414394.patch.779372437189@nixpkgs.nixlore.dev>
References: <414394@nixpkgs.nixlore.dev> <414394.patch.779372437189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414394#discussion_r2131569255
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/refind/refind-install.py b/nixos/modules/system/boot/loader/refind/refind-install.py
> @@ -0,0 +1,344 @@
> [...]
> +
> +
> +refind_dir = None
> +libc = ctypes.CDLL("libc.so.6")
> +install_config = json.load(open('@configPath@', 'r'))
> +
> +
> +def config(*path: List[str]) -> Optional[Any]:

I have thought about replacing this function with direct value substitution, kind of how system-boot does it, for better typesafety. But let me know if you have other solutions.
