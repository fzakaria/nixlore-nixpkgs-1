From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.openllm: fix `optional-dependencies` attribute
Date: Mon, 01 Jan 2024 16:55:18 +0000
Message-ID: <277751.rc1439058573@nixpkgs.nixlore.dev>
In-Reply-To: <277751.rc1438977700@nixpkgs.nixlore.dev>
References: <277751@nixpkgs.nixlore.dev> <277751.rc1438977700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277751#discussion_r1439058573
X-GitHub-Login: SuperSandro2000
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

> Nope. I don't know how those attributes work or how to test them properly.

optional-dependencies is just a list of python packages which can be optionally enabled. No magic and there is nothing really to test.

> a familiar maintainer should be able to test.

It's a python package. Likely you and me already know more than most person by just looking at this package. :)

---

We probably just need to add the following to transformers to make this work:

```nix
passthru = {
  optional-dependencies.agents = [ diffusers accelerate datasets torch sentencepiece opencv-python pillow ];
};
```
and maybe add a few new inputs.
