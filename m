From: "ivankovnatsky" <ivankovnatsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smctemp: init at 0.6.0
Date: Tue, 29 Apr 2025 19:31:53 +0000
Message-ID: <394206.rc2067210859@nixpkgs.nixlore.dev>
In-Reply-To: <394206.rc2062579638@nixpkgs.nixlore.dev>
References: <394206@nixpkgs.nixlore.dev> <394206.rc2062579638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394206#discussion_r2067210859
X-GitHub-Login: ivankovnatsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sm/smctemp/package.nix b/pkgs/by-name/sm/smctemp/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +    darwin.IOKit
> +  ];
> +
> +  patchPhase = ''
> +    substituteInPlace Makefile \
> +      --replace 'CXX := g++' 'CXX := c++' \
> +      --replace 'CXXFLAGS := -Wall -std=c++17 -g -framework IOKit' \
> +                'CXXFLAGS := -Wall -std=c++17 -g -framework IOKit -Wno-deprecated-declarations -Wno-format-security' \

Yeah, though the package itself is for Darwin only.
