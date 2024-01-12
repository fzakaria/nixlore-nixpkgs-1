From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python311Packages.torchrl: init at 0.2.1
Date: Fri, 12 Jan 2024 06:47:35 +0000
Message-ID: <275195.rc1449917436@nixpkgs.nixlore.dev>
In-Reply-To: <275195.rc1449167364@nixpkgs.nixlore.dev>
References: <275195@nixpkgs.nixlore.dev> <275195.rc1449167364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275195#discussion_r1449917436
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tensordict/default.nix b/pkgs/development/python-modules/tensordict/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +    cloudpickle
> +    numpy
> +    torch
> +  ];
> +
> +  pythonImportsCheck = [
> +    "tensordict"
> +    "tensordict._tensordict"

I added it there because at first the tests were failing because they couldn't find it. Then, I fixed the issue.
I thought that it would better to explicitly check for it in the imports check phase.
I can remove it if you want.
