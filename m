From: "Infinidoge" <Infinidoge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] xonsh.xontribs.xontrib-*: init at various
Date: Thu, 30 Jan 2025 14:52:56 +0000
Message-ID: <354733.rc1935739050@nixpkgs.nixlore.dev>
In-Reply-To: <354733.rc1935130503@nixpkgs.nixlore.dev>
References: <354733@nixpkgs.nixlore.dev> <354733.rc1935130503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354733#discussion_r1935739050
X-GitHub-Login: Infinidoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xo/xonsh/xontribs/xontrib-bashisms/default.nix b/pkgs/by-name/xo/xonsh/xontribs/xontrib-bashisms/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +
> +  preCheck = ''
> +    export HOME=$(mktemp -d)
> +  '';
> +
> +  build-system = [
> +    setuptools
> +  ];

Moved it to under `prePatch` as I consider that part of `src`, and it's consistent with the others.
