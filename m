From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.pulumi-hcloud: init at 1.20.4
Date: Tue, 08 Oct 2024 12:21:25 +0000
Message-ID: <346917.rc1791774177@nixpkgs.nixlore.dev>
In-Reply-To: <346917.rc1790224181@nixpkgs.nixlore.dev>
References: <346917@nixpkgs.nixlore.dev> <346917.rc1790224181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346917#discussion_r1791774177
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pulumi-hcloud/default.nix b/pkgs/development/python-modules/pulumi-hcloud/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +
> +  propagatedBuildInputs = [
> +    parver
> +    pulumi
> +    semver
> +  ];
> +
> +  doCheck = false;

The tests don't run at the moment.
Could you add the pytestCheckHook to the nativeCheckInputs or explicitly disable the test and leave a comment?

> Make sure the tests are enabled using for example [pytestCheckHook](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#using-pytestcheckhook) and, in the case of libraries, are passing for all interpreters. If certain tests fail they can be disabled individually. Try to avoid disabling the tests altogether. In any case, when you disable tests, leave a comment explaining why.

https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#contributing-guidelines-contributing-guidelines
