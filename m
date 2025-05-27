From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gz-math: init at 9.1.0
Date: Tue, 27 May 2025 11:16:36 +0000
Message-ID: <401753.rc2108914417@nixpkgs.nixlore.dev>
In-Reply-To: <401753.patch.5c150cdfc914@nixpkgs.nixlore.dev>
References: <401753@nixpkgs.nixlore.dev> <401753.patch.5c150cdfc914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401753#discussion_r2108914417
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gz/gz-math/package.nix b/pkgs/by-name/gz/gz-math/package.nix
> @@ -0,0 +1,153 @@
> [...]
> +    ]
> +    ++ lib.optionals enablePython [
> +      "-DPYTHON_EXECUTABLE=${python3Packages.python}/bin/python"
> +      "-DPython3_EXECUTABLE=${python3Packages.python}/bin/python"
> +    ]
> +    ++ lib.optionals (!enablePython) [
> +      "-DSKIP_PYBIND11=ON"
> +    ];

`lib.cmakeBool` and `lib.cmakeFeature` would improve this, e.g.
```
cmakeFlags = [ 
    (lib.cmakeBool "SKIP_SWIG" (!enablePython))
    (lib.cmakeBool "SKIP_PYBIND11" (!enablePython)) 
];
```
