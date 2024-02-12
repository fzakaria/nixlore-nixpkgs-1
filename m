From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ext3grep: init at 0.10.2
Date: Mon, 12 Feb 2024 10:01:00 +0000
Message-ID: <288134.rc1485954956@nixpkgs.nixlore.dev>
In-Reply-To: <288134.patch.597c5d2f710b@nixpkgs.nixlore.dev>
References: <288134@nixpkgs.nixlore.dev> <288134.patch.597c5d2f710b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288134#discussion_r1485954956
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ex/ext3grep/package.nix b/pkgs/by-name/ex/ext3grep/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "A tool to investigate an ext3 file system for deleted content and possibly recover it";
> +    mainProgram = "ext3grep";
> +    homepage = "https://code.google.com/archive/p/ext3grep/";
> +    maintainers = with maintainers; [ d3vil0p3r ];
> +    platforms = platforms.unix;

the darwin builds are [failing](https://logs.ofborg.org/?key=nixos/nixpkgs.288134&attempt_id=e407ad98-9edc-40cb-8598-d9334114e489) -- should this be narrowed to `platforms.linux` ? perhaps the debian patches for clang would fix the build.
