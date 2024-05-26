From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.trainer: fix build
Date: Sun, 26 May 2024 00:33:25 +0000
Message-ID: <314698.rc1614973481@nixpkgs.nixlore.dev>
In-Reply-To: <314698.patch.e54355ea2046@nixpkgs.nixlore.dev>
References: <314698@nixpkgs.nixlore.dev> <314698.patch.e54355ea2046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314698#discussion_r1614973481
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/trainer/default.nix b/pkgs/development/python-modules/trainer/default.nix
> @@ -30,6 +32,16 @@ buildPythonPackage {
>      hash = "sha256-z6TOzWqE3NytkdG3nUzh9GpFVGQEXFyzSQ8gvdB4wiw=";
>    };
>  
> +  patches = lib.optionals (pythonAtLeast "3.12") [
> +    (fetchpatch {
> +      name = "Add support for Python 3.12";
> +      hash = "sha256-Yoory1fCwmczxNe7vknD9ynK/0ZtHuPQ2EiM1X9wKYM=";
> +      url = "https://github.com/coqui-ai/Trainer/pull/143.patch";

```suggestion
      name = "add-support-for-python312.patch";
      hash = "sha256-Yoory1fCwmczxNe7vknD9ynK/0ZtHuPQ2EiM1X9wKYM=";
      url = "https://github.com/coqui-ai/Trainer/commit/0278012c7e6f5972b656d11757add4ab89f6d272.patch";
```
Is this commit what we need here?
Could you fetch a commit since the contents may be changed by a force push?
