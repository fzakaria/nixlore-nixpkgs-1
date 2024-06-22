From: "pastly" <pastly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Re-add grab-site with updates to dependencies for python 3.12
Date: Sat, 22 Jun 2024 19:45:38 +0000
Message-ID: <321601.rc1649779841@nixpkgs.nixlore.dev>
In-Reply-To: <321601.rc1649600397@nixpkgs.nixlore.dev>
References: <321601@nixpkgs.nixlore.dev> <321601.rc1649600397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321601#discussion_r1649779841
X-GitHub-Login: pastly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/grab-site/default.nix b/pkgs/tools/backup/grab-site/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +    autobahn
> +    fb-re2
> +    websockets
> +    faust-cchardet
> +  ];
> +
> +  checkPhase = ''
> +    export PATH=$PATH:$out/bin

That seems to be incorrect, as the `bash ./tests/offline-tests` on the next line fails to execute, complaining about `grab-site` not being in the path. So for now I'm leaving the `PATH` line here.
