From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] e3-core: init at 22.3.1
Date: Fri, 17 Nov 2023 04:08:39 +0000
Message-ID: <267758.rc1396683243@nixpkgs.nixlore.dev>
In-Reply-To: <267758.patch.80887851ff20@nixpkgs.nixlore.dev>
References: <267758@nixpkgs.nixlore.dev> <267758.patch.80887851ff20@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267758#discussion_r1396683243
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/e3-core/default.nix b/pkgs/development/python-modules/e3-core/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +
> +  pythonImportsCheck = [ "e3" ];
> +
> +  # e3-core is tested with tox; it's hard to test without internet.
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    changelog = "https://github.com/AdaCore/e3-core/releases/tag/v${version}";

You can use `${src.rev}` to pick an already established reference to the repo tag
```suggestion
    changelog = "https://github.com/AdaCore/e3-core/releases/tag/${src.rev}";
```
