From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] beets: modernize and disable failing test
Date: Fri, 28 Feb 2025 08:43:29 +0000
Message-ID: <385592.rc1975027118@nixpkgs.nixlore.dev>
In-Reply-To: <385592.patch.75bddc6a8fb8@nixpkgs.nixlore.dev>
References: <385592@nixpkgs.nixlore.dev> <385592.patch.75bddc6a8fb8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385592#discussion_r1975027118
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/beets/common.nix b/pkgs/tools/audio/beets/common.nix
> @@ -144,6 +145,7 @@ python3Packages.buildPythonApplication {
>        mock
>        rarfile
>        responses
> +      writableTmpDirAsHomeHook
>      ]

Personally I don't mind that much the fact a non Python package is mixed here, but I was thinking of:

```suggestion
    ] ++ [
      writeableTmpDirAsHomeHook
    ]
