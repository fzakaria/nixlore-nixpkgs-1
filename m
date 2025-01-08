From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] agnos: init at 0.1.0, nixos/agnos: init
Date: Wed, 08 Jan 2025 09:42:52 +0000
Message-ID: <351678.rc1906896399@nixpkgs.nixlore.dev>
In-Reply-To: <351678.patch.7757648f8243@nixpkgs.nixlore.dev>
References: <351678@nixpkgs.nixlore.dev> <351678.patch.7757648f8243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351678#discussion_r1906896399
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -111,6 +111,7 @@ in {
>    aesmd = runTestOn ["x86_64-linux"] ./aesmd.nix;
>    agate = runTest ./web-servers/agate.nix;
>    agda = handleTest ./agda.nix {};
> +  agnos = handleTest ./agnos.nix {};

```suggestion
  agnos = discoverTests (import ./agnos.nix);
```
Since there is more than one test, this would be preferred.

You may need to check whether the use in passthru.tests still works
