From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] agda.withPackages: allow installing Agda without GHC using `ghc = null;`
Date: Wed, 28 May 2025 15:15:08 +0000
Message-ID: <411666.c2916724361@nixpkgs.nixlore.dev>
In-Reply-To: <411666@nixpkgs.nixlore.dev>
References: <411666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411666#issuecomment-2916724361
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested with:

```
$ nix-build --expr 'with import ./. { }; agda.withPackages { pkgs = [ ]; ghc = null; }'
$ nix path-info --recursive --size --closure-size --human-readable ./result
/nix/store/3578d0cacv8qb9mfp8na803svifqllrg-ncurses-6.5                    3.6 MiB         3.6 MiB
/nix/store/8ivrpmp3arvxbr6imdwm2d28q9cjsqvi-bash-5.2p37                    2.6 MiB         2.6 MiB
/nix/store/8jd10hrn16pzwy6jrfbrwcgyb4vlb5yz-Agda-2.7.0.1-data            926.1 KiB       926.1 KiB
/nix/store/9yhjz5n1j4m810q9hqjl3czs2rhvglq1-libffi-39                    151.8 KiB       151.8 KiB
/nix/store/fhza62gkyw0mp1h2zls6pl1832zjjf26-libiconv-109                  43.7 MiB        43.7 MiB
/nix/store/nvss2yn25aqrsri04bxj6izw2gwb65fy-zlib-1.3.1                   123.5 KiB       123.5 KiB
/nix/store/xppzbf3fssn7g35ixgzifkwj54x419n5-libcxx-19.1.7                  4.0 MiB         4.0 MiB
/nix/store/v3l2cvzc07qvgfb8647ib3yp7rwcdyk3-gmp-with-cxx-6.3.0           568.8 KiB         4.5 MiB
/nix/store/k3awkd9myg5hbmgv6xfrgbdr5050h07k-Agda-2.7.0.1-bin             131.8 MiB       184.9 MiB
/nix/store/qk0c9wbckb869n766zhq81jj3picrdx9-libraries                      0.1 KiB         0.1 KiB
/nix/store/gaqm3fx475c24r26xai4ris8yq81ww4g-agdaWithPackages-2.7.0.1       1.0 KiB       187.5 MiB
```
