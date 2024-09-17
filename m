From: "mattpolzin" <mattpolzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] alot: v0.10 -> v0.11
Date: Tue, 17 Sep 2024 04:03:07 +0000
Message-ID: <339844.rc1762251344@nixpkgs.nixlore.dev>
In-Reply-To: <339844.patch.8822e6282299@nixpkgs.nixlore.dev>
References: <339844@nixpkgs.nixlore.dev> <339844.patch.8822e6282299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339844#discussion_r1762251344
X-GitHub-Login: mattpolzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/alot/default.nix b/pkgs/applications/networking/mailreaders/alot/default.nix
> @@ -23,16 +25,18 @@ with python311.pkgs; buildPythonApplication rec {
> [...]
> -    sha256 = "sha256-1reAq8X9VwaaZDY5UfvcFzHDKd71J88CqJgH3+ANjis=";
> +    rev = "refs/tags/${version}";
> +    sha256 = "sha256-mXaRzl7260uxio/BQ36BCBxgKhl1r0Rc6PwFZA8qNqc=";
>    };
>  
>    postPatch = ''
>      substituteInPlace alot/settings/manager.py \
>        --replace /usr/share "$out/share"

 I'd recommend swapping `--replace` for `--replace-fail` while you're in here so we get a heads up if things that are being replaced change upstream.
