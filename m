From: "pcboy" <pcboy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.textual: 0.86.1 -> 1.0.0
Date: Thu, 02 Jan 2025 04:24:24 +0000
Message-ID: <370103.rc1900530667@nixpkgs.nixlore.dev>
In-Reply-To: <370103.patch.a5d01f718eaf@nixpkgs.nixlore.dev>
References: <370103@nixpkgs.nixlore.dev> <370103.patch.a5d01f718eaf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370103#discussion_r1900530667
X-GitHub-Login: pcboy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/memray/package.nix b/pkgs/by-name/me/memray/package.nix
> @@ -48,7 +48,7 @@ python3Packages.buildPythonApplication rec {
>        pytest-textual-snapshot
>        pytestCheckHook
>      ]
> -    ++ lib.optionals (pythonOlder "3.12") [ greenlet ];
> +    ++ lib.optionals (pythonOlder "3.14") [ greenlet ];

Should be 3.14, otherwise test_greenlet.py fails. 

https://github.com/bloomberg/memray/blob/a9237b4b3fc5f83df40bd914a18c7f7a18743270/setup.py#L116
