From: "Radvendii" <Radvendii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] Allow redeploying to interactive tests
Date: Wed, 18 Sep 2024 13:56:30 +0000
Message-ID: <281331.rc1765111524@nixpkgs.nixlore.dev>
In-Reply-To: <281331.rc1763329095@nixpkgs.nixlore.dev>
References: <281331@nixpkgs.nixlore.dev> <281331.rc1763329095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281331#discussion_r1765111524
X-GitHub-Login: Radvendii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/test_driver/__init__.py b/nixos/lib/test-driver/test_driver/__init__.py
> @@ -112,6 +134,15 @@ def main() -> None:
>  
>      args = arg_parser.parse_args()
>  
> +    # print the info needed to update another Driver
> +    # TODO: properly escape these arguments

The only cases I can think of where this would cause a problem are
1. if someone had a truly psychotic CWD with a newline in it.
2. if they're doing something very weird with the test driver by passing arguments in manually **and** they're using paths with spaces (or newlines) in them.

Technically not impossible, but I would be surprised if it came up in practice. And escaping stuff means decoding it on the other end. It just adds a bunch of complexity so I didn't bother.
