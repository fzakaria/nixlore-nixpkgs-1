From: "Qyriad" <Qyriad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tracexec: Packaging improvements
Date: Sat, 18 May 2024 22:15:39 +0000
Message-ID: <310158.rc1605904449@nixpkgs.nixlore.dev>
In-Reply-To: <310158.patch.57bf7a089624@nixpkgs.nixlore.dev>
References: <310158@nixpkgs.nixlore.dev> <310158.patch.57bf7a089624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310158#discussion_r1605904449
X-GitHub-Login: Qyriad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/tracexec/package.nix b/pkgs/by-name/tr/tracexec/package.nix
> @@ -1,37 +1,68 @@
> [...]
> +  ];
> +
>    postInstall = ''
> +    # Remove test binaries (e.g. `empty-argv`, `corrupted-envp`) and only retain `tracexec`
>      find "$out/bin" -type f \! -name tracexec -print0 | xargs -0 rm -v
> +
> +    install -Dm644 LICENSE -t "$out/share/licenses/${pname}/"
> +    install -Dm644 THIRD_PARTY_LICENSES.HTML -t "$out/share/licenses/${pname}/"

`pname` probably shouldn't be reused for the license directory
