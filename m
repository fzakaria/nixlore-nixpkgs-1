From: "Luis-Licea" <Luis-Licea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/localsend: init
Date: Fri, 12 Jul 2024 19:38:59 +0000
Message-ID: <311189.rc1676382932@nixpkgs.nixlore.dev>
In-Reply-To: <311189.rc1676291303@nixpkgs.nixlore.dev>
References: <311189@nixpkgs.nixlore.dev> <311189.rc1676291303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311189#discussion_r1676382932
X-GitHub-Login: Luis-Licea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/localsend.nix b/nixos/tests/localsend.nix
> @@ -0,0 +1,21 @@
> [...]
> +  { ... }:
> +  {
> +    name = "localsend";
> +
> +    nodes.machine =
> +      { ... }:
> +      {
> +        imports = [ ./common/x11.nix ];

Does the Wayland module provide a graphical interface that we can wait for? The test relies on the command `machine.wait_for_window("LocalSend", 10)`. If the same functionality can be tested using Wayland, then I would also prefer to use Wayland instead of X11 for the test, but if I remember correctly, the Wayland module sets up a headless VM.

I do not have electicity at home at the moment so I will not be able to test using Wayland instead of X11 for at least a few days.
