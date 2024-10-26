From: "jnsgruk" <jnsgruk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spread: init at 0-unstable-2023-03-01
Date: Sat, 26 Oct 2024 13:46:24 +0000
Message-ID: <351434.rc1817854599@nixpkgs.nixlore.dev>
In-Reply-To: <351434.rc1817852887@nixpkgs.nixlore.dev>
References: <351434@nixpkgs.nixlore.dev> <351434.rc1817852887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351434#discussion_r1817854599
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spread/package.nix b/pkgs/by-name/sp/spread/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +    # Replace direct calls to /bin/bash
> +    substituteInPlace spread/lxd.go --replace-fail '"/bin/bash", ' '"/usr/bin/env", "bash", '
> +    substituteInPlace spread/client.go --replace-fail '"/bin/bash", ' '"/usr/bin/env", "bash", '
> +    substituteInPlace spread/project.go --replace-fail '"/bin/bash", ' '"/usr/bin/env", "bash", '
> +  '';
> +
> +  postInstall = ''
> +    wrapProgram $out/bin/spread --prefix PATH ${

Good catch, thanks!
