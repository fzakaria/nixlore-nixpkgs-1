From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] `buildPythonPackage` , `buildPythonApplication`: take `installCheck`-related attributes directly
Date: Mon, 08 Jul 2024 02:57:21 +0000
Message-ID: <324124.c2212884664@nixpkgs.nixlore.dev>
In-Reply-To: <324124@nixpkgs.nixlore.dev>
References: <324124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324124#issuecomment-2212884664
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The issue is that we are
>
> - specifying the installCherkPhase attributes using the checkPhase arguments of buildPython* and
> - pretending that we are using checkPhase in the corresponding section of the Nixpkgs Manual.
>
> It is not about choosing between chcekPhase and installCheckPhase but about informing users of the build helpers about this choice.

The manual notes that checkPhase is used instead of installCheckPhase.
However, I do not know why we adopted checkPhase and not installCheckPhase as it was.
Perhaps because installCheckPhase was rarely used and unfamiliar to most people?

> The [checkPhase](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#ssec-check-phase) for python maps to the installCheckPhase on a normal derivation. This is due to many python packages not behaving well to the pre-installed version of the package. Version info, and natively compiled extensions generally only exist in the install directory, and thus can cause issues when a test suite asserts on that behavior.

https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#testing-python-packages-testing-python-packages
