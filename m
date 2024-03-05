From: "iFreilicht" <iFreilicht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] persepolis: 3.2.0 -> 4.0.1
Date: Tue, 05 Mar 2024 15:49:57 +0000
Message-ID: <292837.rc1513065497@nixpkgs.nixlore.dev>
In-Reply-To: <292837.rc1511830276@nixpkgs.nixlore.dev>
References: <292837@nixpkgs.nixlore.dev> <292837.rc1511830276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292837#discussion_r1513065497
X-GitHub-Login: iFreilicht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/persepolis/default.nix b/pkgs/tools/networking/persepolis/default.nix
> @@ -18,33 +18,26 @@
> [...]
>      repo = "persepolis";
> -    rev = version;
> -    sha256 = "1rh7q432ynbysapsd075nif975ync71icpb71x2mb4j8jx1vzs45";
> +    rev = "refs/tags/${version}";
> +    sha256 = "sha256-2S6s/tWhI9RBFA26jkwxYTGeaok8S8zv/bY+Zr8TOak=";
>    };
>  
>    # see: https://github.com/persepolisdm/persepolis/blob/3.2.0/setup.py#L130

The issue was that the tests checked for the presence of some dependencies that weren't found. I now enabled the checkPhase again and instead fixed the tests themselves.
