From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.triton-bin: 2.1.0 -> 3.1.0
Date: Wed, 16 Oct 2024 23:30:04 +0000
Message-ID: <329674.rc1803908295@nixpkgs.nixlore.dev>
In-Reply-To: <329674.patch.c5eb288cc7c4@nixpkgs.nixlore.dev>
References: <329674@nixpkgs.nixlore.dev> <329674.patch.c5eb288cc7c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329674#discussion_r1803908295
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/triton/binary-hashes.nix b/pkgs/development/python-modules/triton/binary-hashes.nix
> @@ -7,26 +7,31 @@
> [...]
> +      hash = "sha256-QQBPsa6aU/yz6XB0X+uH8OPJTGzhuobpX6O4U3iUvvc=";
>      };
>      x86_64-linux-310 = {
> -      name = "triton-2.1.0-cp310-cp310-linux_x86_64.whl";
> -      url = "https://download.pytorch.org/whl/triton-2.1.0-0-cp310-cp310-manylinux2014_x86_64.manylinux_2_17_x86_64.whl";
> -      hash = "sha256-ZkOZI6MNXUg5mwip6uEDcPbCYaXshkpkmDuuYxUtOdc=";
> +      name = "triton-3.0.0-cp310-cp310-manylinux_2_17_x86_64.manylinux2014_x86_64.whl ";
> +      url = "https://files.pythonhosted.org/packages/15/67/84e5a4b7b45bdeb11da26a67dfa2b988c512abbcbcad8cbc30aa579051b2/triton-3.0.0-cp310-cp310-manylinux_2_17_x86_64.manylinux2014_x86_64.whl";

Right, about this 1, as I mentioned in https://github.com/NixOS/nixpkgs/pull/328247 I am concerned about changing provenance. We used to download from one party (pytorch) now we're downloading from another (pypi) which was just recently specifically exploited in the context of pytorch.

Did pytorch stop distributing triton wheels or what's the situation here?
