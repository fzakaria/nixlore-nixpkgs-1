From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Perlless Activation
Date: Wed, 29 Nov 2023 19:31:28 +0000
Message-ID: <270727.rc1409775296@nixpkgs.nixlore.dev>
In-Reply-To: <270727.rc1408916725@nixpkgs.nixlore.dev>
References: <270727@nixpkgs.nixlore.dev> <270727.rc1408916725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270727#discussion_r1409775296
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/etc/build-composefs-dump.py b/nixos/modules/system/etc/build-composefs-dump.py
> @@ -0,0 +1,198 @@
> [...]
> +
> +class FileType(Enum):
> +    directory = "4"
> +    file = "10"
> +    symlink = "12"
> +
> +
> +class ComposefsPath:

It used to be a dataclass but since I provide my own constructor and don't use __repr__, the dataclass just doesnt provide anything useful.
