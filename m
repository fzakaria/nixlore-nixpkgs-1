From: "arunoruto" <arunoruto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.taichi: init at 1.7.3
Date: Sun, 05 Jan 2025 02:26:23 +0000
Message-ID: <370780.rc1903183711@nixpkgs.nixlore.dev>
In-Reply-To: <370780.rc1903116823@nixpkgs.nixlore.dev>
References: <370780@nixpkgs.nixlore.dev> <370780.rc1903116823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370780#discussion_r1903183711
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/taichi/default.nix b/pkgs/development/python-modules/taichi/default.nix
> @@ -0,0 +1,250 @@
> [...]
> +    ]
> +    ++ lib.optionals enableOpenGL [ libGL ];
> +
> +  cmakeFlag =
> +    flag: cflag:
> +    "-D" + cflag + "=" + (if (lib.typeOf flag == "bool") then (if flag then "ON" else "OFF") else flag);
> +
> +  cmakeFlags = lib.attrsets.mapAttrsToList (name: value: (cmakeFlag value name)) {

I took that function from a different package, since it made it a bit easier to specify things. I guess they flipped the `name` and `value`, and `flag` and `cflag` variables. I changed it to be the more logical order now.
