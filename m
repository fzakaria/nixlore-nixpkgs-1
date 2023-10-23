From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-sam-cli: from 1.90 -> 1.98 | for bugfix related to sam init
Date: Mon, 23 Oct 2023 16:38:58 +0000
Message-ID: <261301.rc1368963702@nixpkgs.nixlore.dev>
In-Reply-To: <261301.patch.ee8a7accf156@nixpkgs.nixlore.dev>
References: <261301@nixpkgs.nixlore.dev> <261301.patch.ee8a7accf156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261301#discussion_r1368963702
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/aws-sam-cli/default.nix b/pkgs/development/tools/aws-sam-cli/default.nix
> @@ -26,6 +43,7 @@ python3.pkgs.buildPythonApplication rec {
>      pyopenssl
>      pyyaml
>      rich
> +    click
>      ruamel-yaml
>      serverlessrepo

Hello!
Thanks for your help on this aws-sam-cli upgrade :)

You also need to add the boto3-stubs dependencies:
* https://github.com/NixOS/nixpkgs/pull/249774#issuecomment-1717958552
* https://github.com/NixOS/nixpkgs/pull/258679

Otherwise, aws-sam-cli will fail when you launch lambda invocations "locally" with `sam local invoke`.

I've updated my PR with these new boto3-stubs dependencies, with v1.99.0 update, and also enabled the aws-sam-cli unit tests to ensure everything is working as expected: https://github.com/NixOS/nixpkgs/pull/249774

What do you think?
