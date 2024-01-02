From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sqlelf: init at 0.3
Date: Tue, 02 Jan 2024 11:58:55 +0000
Message-ID: <278142.rc1439384817@nixpkgs.nixlore.dev>
In-Reply-To: <278142.patch.b80606f754b3@nixpkgs.nixlore.dev>
References: <278142@nixpkgs.nixlore.dev> <278142.patch.b80606f754b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278142#discussion_r1439384817
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sq/sqlelf/package.nix b/pkgs/by-name/sq/sqlelf/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +  ];
> +
> +  pytestFlagsArray = [
> +    "-m" "not\\ slow"
> +  ];
> +
> +  preCheck = ''
> +    for test in tests/*; do

```suggestion
    for test in tests/*.py; do
```

Is probably a little more robust.
