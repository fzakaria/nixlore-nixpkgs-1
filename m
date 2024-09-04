From: "cipher-clone" <cipher-clone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] passhole: init at 1.10.0
Date: Wed, 04 Sep 2024 14:33:07 +0000
Message-ID: <338373.rc1743920124@nixpkgs.nixlore.dev>
In-Reply-To: <338373.rc1743674189@nixpkgs.nixlore.dev>
References: <338373@nixpkgs.nixlore.dev> <338373.rc1743674189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338373#discussion_r1743920124
X-GitHub-Login: cipher-clone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/passhole/package.nix b/pkgs/by-name/pa/passhole/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +    ++ [ pykeepass-cache ];
> +
> +  doCheck = true;
> +  checkPhase = ''
> +    ${python3}/bin/python test/tests.py
> +  '';
> +
> +  meta = with lib; {

Why though? I ran a quick `grep -rI "meta = with lib;.*" | wc -l` and I got 22961 results. So, I think the syntax is already pretty favored in the codebase. Is there a specific reason for you suggesting otherwise?
