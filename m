From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] treewide: pytestFlagsArray -> pytestFlags and join flag and option argument
Date: Thu, 12 Jun 2025 22:48:52 +0000
Message-ID: <416213.rc2143778382@nixpkgs.nixlore.dev>
In-Reply-To: <416213.rc2143639022@nixpkgs.nixlore.dev>
References: <416213@nixpkgs.nixlore.dev> <416213.rc2143639022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416213#discussion_r2143778382
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/beets/plugins/copyartifacts.nix b/pkgs/tools/audio/beets/plugins/copyartifacts.nix
> @@ -44,7 +44,10 @@ python3Packages.buildPythonApplication rec {
>      writableTmpDirAsHomeHook
>    ];
>  
> -  pytestFlagsArray = [ "-r fEs" ];
> +  pytestFlags = [
> +    # -r fEs
> +    "-rfEs"
> +  ];

> Wow, that is a horrible mix of short-opt and argument.

Each character in the option argument means a condition, and neither the `-r` flag nor the conditions have long form.

https://docs.pytest.org/en/latest/how-to/output.html#producing-a-detailed-summary-report

The author must be a fan of [J-lang](https://en.wikipedia.org/wiki/J_(programming_language)).
