From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.openllm: fix `optional-dependencies` attribute
Date: Mon, 01 Jan 2024 10:35:34 +0000
Message-ID: <277751.rc1439002805@nixpkgs.nixlore.dev>
In-Reply-To: <277751.rc1438977700@nixpkgs.nixlore.dev>
References: <277751@nixpkgs.nixlore.dev> <277751.rc1438977700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277751#discussion_r1439002805
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openllm/default.nix b/pkgs/development/python-modules/openllm/default.nix
> @@ -91,7 +91,7 @@ buildPythonPackage rec {
>        # diffusers
>        soundfile
>        transformers
> -    ] ++ transformers.optional-dependencies.agents;
> +    ];

Nope. I don't know how those attributes work or how to test them properly. I can only build them as is :)

It probably should provide something at  https://github.com/huggingface/transformers/blob/3cefac1d974db5e2825a0cb2b842883a628be7a0/setup.py#L412 . But that would be new functionality which a familiar maintainer should be able to test.
