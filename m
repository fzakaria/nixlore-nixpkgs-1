From: "wrmilling" <wrmilling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chirp: 0.4.0-unstable-2024-05-24 -> 0.4.0-unstable-2024-07-05, python311Packages.suds: init at 1.1.2
Date: Thu, 11 Jul 2024 20:14:53 +0000
Message-ID: <326171.rc1674636465@nixpkgs.nixlore.dev>
In-Reply-To: <326171.rc1674409581@nixpkgs.nixlore.dev>
References: <326171@nixpkgs.nixlore.dev> <326171.rc1674409581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326171#discussion_r1674636465
X-GitHub-Login: wrmilling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/chirp/default.nix b/pkgs/applications/radio/chirp/default.nix
> @@ -10,13 +10,13 @@
>  
>  python3.pkgs.buildPythonApplication rec {
>    pname = "chirp";
> -  version = "0.4.0-unstable-2024-05-24";
> +  version = "0.4.0-unstable-2024-07-05";

Adding the following to chirp causes the build to fail to find the `suds` package: 

```
pyproject = true;
build-system = with python3.pkgs; [ setuptools ];
```

Any objection to holding off on non-update related changes to the `chirp` package till after this PR?
