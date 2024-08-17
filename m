From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.speechrecognition: add optional dependencies and devendor dependencies
Date: Sat, 17 Aug 2024 13:21:48 +0000
Message-ID: <334707.rc1720776208@nixpkgs.nixlore.dev>
In-Reply-To: <334707.patch.07544dd438da@nixpkgs.nixlore.dev>
References: <334707@nixpkgs.nixlore.dev> <334707.patch.07544dd438da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334707#discussion_r1720776208
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/speechrecognition/default.nix b/pkgs/development/python-modules/speechrecognition/default.nix
> @@ -26,29 +32,43 @@ buildPythonPackage rec {
> [...]
> -    soundfile
> -  ];
> +  optional-dependencies = {
> +    amazone = [ boto3 ];
> +    google-cloud-speech = [ google-cloud-speech ];
> +    lex = [ boto3 ];
> +    pocketsphinx = [ pocketsphinx ];
> +    tensorflow = [ tensorflow ];

Where are these dependencies defined?
