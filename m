From: "Trundle" <Trundle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pulumi: 3.72.2 -> 3.89.0
Date: Tue, 24 Oct 2023 15:06:10 +0000
Message-ID: <263085.rc1370368527@nixpkgs.nixlore.dev>
In-Reply-To: <263085.patch.729a6a2881d9@nixpkgs.nixlore.dev>
References: <263085@nixpkgs.nixlore.dev> <263085.patch.729a6a2881d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263085#discussion_r1370368527
X-GitHub-Login: Trundle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/pulumi-packages/pulumi-language-python.nix b/pkgs/tools/admin/pulumi-packages/pulumi-language-python.nix
> @@ -36,10 +27,4 @@ buildGoModule rec {
>    nativeCheckInputs = [
>      python3
>    ];
> -

This breaks Python stacks (because `pulumi-language-python-exec` is missing). The following fixes it:

```nix
  postInstall = ''
    cp ../pulumi-language-python-exec           $out/bin
    cp ../../dist/pulumi-resource-pulumi-python $out/bin
    cp ../../dist/pulumi-analyzer-policy-python $out/bin
  '';
```
