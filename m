From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] garmindb: init at 3.6.3
Date: Fri, 21 Feb 2025 17:45:36 +0000
Message-ID: <383553.rc1965936836@nixpkgs.nixlore.dev>
In-Reply-To: <383553.patch.d9628b894fe6@nixpkgs.nixlore.dev>
References: <383553@nixpkgs.nixlore.dev> <383553.patch.d9628b894fe6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383553#discussion_r1965936836
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ga/garmindb/package.nix b/pkgs/by-name/ga/garmindb/package.nix
> @@ -0,0 +1,75 @@
> [...]
> +    "tqdm"
> +    "fitfile"
> +    "tcxfile"
> +    "idbutils"
> +  ];
> +
> +  preCheck = ''
> +    export HOME=$(mktemp -d)

Add `writableTmpDirAsHomeHook` to nativeCheckInputs instead.
