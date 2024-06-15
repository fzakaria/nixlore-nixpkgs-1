From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] wstunnel: 9.6.2 -> 9.7.0
Date: Sat, 15 Jun 2024 11:13:46 +0000
Message-ID: <319516.rc1641047442@nixpkgs.nixlore.dev>
In-Reply-To: <319516.rc1640413493@nixpkgs.nixlore.dev>
References: <319516@nixpkgs.nixlore.dev> <319516.rc1640413493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319516#discussion_r1641047442
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ws/wstunnel/package.nix b/pkgs/by-name/ws/wstunnel/package.nix
> @@ -3,30 +3,46 @@
> [...]
> +    expected="${pname} ${version}"
> +    echo "Check that 'wstunnel --version' returns: $expected"
> +    if [[ "$actual" != "$expected" ]]; then
> +      echo "'wstunnel --version' returned: $actual"
> +      exit 1
> +    fi
> +    runHook postInstallCheck
> +  '';

Right, good point.
