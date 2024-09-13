From: "taha-yassine" <taha-yassine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aider-chat: skip version check in tests
Date: Fri, 13 Sep 2024 01:46:56 +0000
Message-ID: <341441.rc1758044614@nixpkgs.nixlore.dev>
In-Reply-To: <341441.patch.df8c8b2e6244@nixpkgs.nixlore.dev>
References: <341441@nixpkgs.nixlore.dev> <341441.patch.df8c8b2e6244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341441#discussion_r1758044614
X-GitHub-Login: taha-yassine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ai/aider-chat/package.nix b/pkgs/by-name/ai/aider-chat/package.nix
> @@ -51,9 +51,11 @@ python3.pkgs.buildPythonApplication {
>        numpy
>        packaging
>        pathspec
> +      pexpect
>        pillow
>        playwright
>        prompt-toolkit
> +      ptyprocess

`ptyprocess` is an upstream dependency of `pexpect`. Is it really needed here?
