From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ax25ms: init at unstable-2024-04-28
Date: Tue, 30 Apr 2024 21:53:17 +0000
Message-ID: <307520.rc1585564734@nixpkgs.nixlore.dev>
In-Reply-To: <307520.rc1585525292@nixpkgs.nixlore.dev>
References: <307520@nixpkgs.nixlore.dev> <307520.rc1585525292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307520#discussion_r1585564734
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ax/ax25ms/package.nix b/pkgs/by-name/ax/ax25ms/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +    automake
> +  ];
> +
> +  postInstall = ''
> +    set +e
> +    for binary_path in "$out/bin"/*; do
> +      filename=$(basename "$binary_path")
> +      mv "$binary_path" "$out/bin/ax25ms-$filename"

Because otherwise, you will have anonymous programs such as `uploader` and `downloader` on your path, which don't inform you of where they came, and are likely to have name conflicts with other programs on the PATH. You would not know where `downloader` and `uploader` from unless you inspect further with `which`. The same issue existed in https://github.com/NixOS/nixpkgs/pull/298737 where this was fixed also. It's definitely a good thing to do.
