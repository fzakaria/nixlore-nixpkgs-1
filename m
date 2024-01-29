From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pretalx: init 2023.1.3
Date: Mon, 29 Jan 2024 23:06:48 +0000
Message-ID: <280821.rc1470344408@nixpkgs.nixlore.dev>
In-Reply-To: <280821.r1849883527@nixpkgs.nixlore.dev>
References: <280821@nixpkgs.nixlore.dev> <280821.r1849883527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280821#discussion_r1470344408
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/pretalx/default.nix b/pkgs/servers/web-apps/pretalx/default.nix
> @@ -0,0 +1,206 @@
> [...]
> +    ];
> +  };
> +
> +  postBuild = ''
> +    rm -r ./src/pretalx/frontend/schedule-editor
> +    ln -s ${frontend}/lib/node_modules/@pretalx/schedule-editor ./src/pretalx/frontend/schedule-editor
> +
> +    PYTHONPATH=$PYTHONPATH:./src python -m pretalx rebuild

This line could use a comment
