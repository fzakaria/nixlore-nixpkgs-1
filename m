From: "Sepero" <Sepero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/29] Request to Added temp-throttle package
Date: Sat, 27 Apr 2024 18:18:13 +0000
Message-ID: <307074.rc1581877038@nixpkgs.nixlore.dev>
In-Reply-To: <307074.rc1581850284@nixpkgs.nixlore.dev>
References: <307074@nixpkgs.nixlore.dev> <307074.rc1581850284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307074#discussion_r1581877038
X-GitHub-Login: Sepero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/temp-throttle/package.nix b/pkgs/by-name/te/temp-throttle/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +    maintainers = with maintainers; [ Sepero ];
> +  };
> +
> +  installPhase = ''
> +    mkdir -p $out/bin $out/etc
> +    cp usr/sbin/temp-throttle $out/bin/
> +    cp etc/temp-throttle.conf $out/etc/temp-throttle.conf.example
> +  '';

I have made the inclusion of hooks. Though perhaps I should not be overriding installPhase? The script doesn't need compiling. Is there a more preferable function for simply copying over the necessary files?
