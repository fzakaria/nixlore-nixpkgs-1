From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] show-midi: init at 0.8.0
Date: Sun, 31 Dec 2023 14:51:04 +0000
Message-ID: <277901.rc1438894581@nixpkgs.nixlore.dev>
In-Reply-To: <277901.rc1438892025@nixpkgs.nixlore.dev>
References: <277901@nixpkgs.nixlore.dev> <277901.rc1438892025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277901#discussion_r1438894581
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/show-midi/package.nix b/pkgs/by-name/sh/show-midi/package.nix
> @@ -0,0 +1,84 @@
> [...]
> +    libXcursor
> +  ];
> +
> +  enableParallelBuilding = true;
> +
> +  makeFlags = [
> +    "-C"
> +    "Builds/LinuxMakefile"

`"-C" "Builds/LinuxMakefile"` doesn't work well with the auto-formatter, but I can do `"-C Builds/LinuxMakefile"`.

I did try `makefile = "..."`, but it doesn't change the working directory, which is needed.
