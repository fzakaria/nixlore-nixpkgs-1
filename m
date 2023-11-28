From: "Samuel-Martineau" <Samuel-Martineau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] pastebinit: change upstream to maintained fork, add tests, and manpage
Date: Tue, 28 Nov 2023 19:15:00 +0000
Message-ID: <268803.rc1408273118@nixpkgs.nixlore.dev>
In-Reply-To: <268803.rc1400155026@nixpkgs.nixlore.dev>
References: <268803@nixpkgs.nixlore.dev> <268803.rc1400155026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268803#discussion_r1408273118
X-GitHub-Login: Samuel-Martineau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/pastebinit/default.nix b/pkgs/tools/misc/pastebinit/default.nix
> @@ -3,47 +3,74 @@
> [...]
> +  doCheck = true;
> +  nativeCheckInputs = buildInputs ++ [ wget cacert ];
> +  checkPhase = ''
> +    export USER="nixpkgs-pastebinit-tests"
> +    teststring="test from pastebinit"
> +    for pastebin in $(ls pastebin.d/*.conf | sed 's~^pastebin.d/\(.*\)\.conf$~\1~'); do
> +      echo "Trying $pastebin"
> +      URL=$(printf "$teststring\n$teststring\n$teststring" | python ./pastebinit -b $pastebin)

I just took inspiration from the upstream tests
