From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pypng: ref -> tag, update homepage, 0.20220715.0 -> 0.20231004.0
Date: Sun, 04 May 2025 18:54:00 +0000
Message-ID: <399313.c2849365640@nixpkgs.nixlore.dev>
In-Reply-To: <399313@nixpkgs.nixlore.dev>
References: <399313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399313#issuecomment-2849365640
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> as I can't find a match for `pypng` in the folder.

Its an indirect fail:
```
/nix/store/drb159dgil7xkk2xa0s7b4c89yk7fjz7-authentik-2025.2.3.drv
├───/nix/store/4dqix5zfqvgm5hjxby7qiqyiwnbd3ajb-python3-3.12.9-env.drv
│   ├───/nix/store/ayhykh74wiqkcn7n09w5lhynnf2igvl7-python3.12-drf-spectacular-0.28.0.drv
│   │   ├───/nix/store/r8hxjdx76l02q8gh93c3fvg3snfzxp1p-python3.12-django-allauth-65.6.0.drv
│   │   │   └───/nix/store/8k6vpy2cppvsdn54lnn9ifm9in1pxdzc-python3.12-qrcode-8.0.drv
│   │   │       └───/nix/store/qzhrkv6y1r0ka7yl4jzy5yld5ig0msks-python3.12-pypng-0.20220715.0.drv
│   │   └───/nix/store/53379whms5arhrjn244258vgxzk1jnbp-python3.12-dj-rest-auth-7.0.1.drv
│   │       └───/nix/store/r8hxjdx76l02q8gh93c3fvg3snfzxp1p-python3.12-django-allauth-65.6.0.drv
│   └───/nix/store/kdswwnx2gaalc72v5xgcg6b84k0c427x-python3.12-authentik-django-2025.2.3.drv
│       └───/nix/store/ayhykh74wiqkcn7n09w5lhynnf2igvl7-python3.12-drf-spectacular-0.28.0.drv
└───/nix/store/2s6di63ywjidchrg5cf4d1z0hijkcx0q-authentik-proxy-2025.2.3.drv
    ├───/nix/store/kdswwnx2gaalc72v5xgcg6b84k0c427x-python3.12-authentik-django-2025.2.3.drv
    └───/nix/store/rcy1dbpkhyg6231ymnajjhqhhqgnl5sv-authentik-proxy-2025.2.3-go-modules.drv
        └───/nix/store/kdswwnx2gaalc72v5xgcg6b84k0c427x-python3.12-authentik-django-2025.2.3.drv
```

Probably the django stuff that is failing somewhere, i'll take another look at the logs
