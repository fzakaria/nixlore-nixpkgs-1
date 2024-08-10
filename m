From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] customtkinter: build from source
Date: Sat, 10 Aug 2024 22:24:49 +0000
Message-ID: <333720.rc1712777425@nixpkgs.nixlore.dev>
In-Reply-To: <333720.rc1712739524@nixpkgs.nixlore.dev>
References: <333720@nixpkgs.nixlore.dev> <333720.rc1712739524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333720#discussion_r1712777425
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/customtkinter/default.nix b/pkgs/development/python-modules/customtkinter/default.nix
> @@ -17,20 +18,24 @@ buildPythonPackage {
> [...]
> +
> +  propagatedBuildInputs = [
> +    darkdetect
> +    packaging
> +    typing-extensions
>    ];
> -  buildInputs = [ tkinter ];
> -  propagatedBuildInputs = [ darkdetect ];

I just ran the test on Linux, and they are all failing pretty much with `no display name and no $DISPLAY environment variable` so we can just remove the pytestCheckHook as test are not going to work in a sandbox.
