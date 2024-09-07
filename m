From: "CertainLach" <CertainLach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python312Packages.vllm: 0.5.3.post1 -> 0.6.0
Date: Sat, 07 Sep 2024 17:12:51 +0000
Message-ID: <340321.rc1748717216@nixpkgs.nixlore.dev>
In-Reply-To: <340321.patch.fef104054086@nixpkgs.nixlore.dev>
References: <340321@nixpkgs.nixlore.dev> <340321.patch.fef104054086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340321#discussion_r1748717216
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/vllm/0002-setup.py-nix-support-respect-cmakeFlags.patch b/pkgs/development/python-modules/vllm/0002-setup.py-nix-support-respect-cmakeFlags.patch
> @@ -1,40 +1,28 @@
> [...]
>  +import json
>  +
>  +if "NIX_ATTRS_JSON_FILE" in os.environ:
>  +    with open(os.environ["NIX_ATTRS_JSON_FILE"], "r") as f:
>  +        NIX_ATTRS = json.load(f)
>  +else:
>  +    NIX_ATTRS = { "cmakeFlags": os.environ.get("cmakeFlags", "").split() }
> ++

```suggestion
```
