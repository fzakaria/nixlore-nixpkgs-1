From: "abysssol" <abysssol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ollama: smaller cuda plus minor simplifications
Date: Tue, 09 Jul 2024 17:25:44 +0000
Message-ID: <324659.rc1670914867@nixpkgs.nixlore.dev>
In-Reply-To: <324659.rc1670596585@nixpkgs.nixlore.dev>
References: <324659@nixpkgs.nixlore.dev> <324659.rc1670596585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324659#discussion_r1670914867
X-GitHub-Login: abysssol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/ollama.nix b/nixos/tests/ollama.nix
> @@ -32,6 +32,7 @@ in
>      };
>  
>      cuda = { ... }: {
> +      nixpkgs.config.allowUnfree = true;

> I overlook the fact that this file is actually a test 🤦

I would never add `nixpkgs.config.allowUnfree = true;` to an actual nixos module. I can definitely see why you would be against that.

> pass pkgs to lib.nixosSystem

So were you not referring here to the expression `nixpkgs.lib.nixosSystem (import nixpkgs {})`?
