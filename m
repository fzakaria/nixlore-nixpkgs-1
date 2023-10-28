From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Pgadmin4: fix build. Also fix flask-security-too
Date: Sat, 28 Oct 2023 12:04:08 +0000
Message-ID: <262702.rc1375242302@nixpkgs.nixlore.dev>
In-Reply-To: <262702.patch.b553f3a109ea@nixpkgs.nixlore.dev>
References: <262702@nixpkgs.nixlore.dev> <262702.patch.b553f3a109ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262702#discussion_r1375242302
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flask-security-too/default.nix b/pkgs/development/python-modules/flask-security-too/default.nix
> @@ -71,6 +72,7 @@ buildPythonPackage rec {
>      flask-wtf
>      itsdangerous
>      passlib
> +    importlib-resources
>    ];

Update the depdendencies. We don't need the packages that flask already provides.

https://github.com/Flask-Middleware/flask-security/blob/5.3.0/pyproject.toml#L41-L51
