From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/localsend: init
Date: Sat, 13 Jul 2024 10:12:00 +0000
Message-ID: <311189.rc1676801194@nixpkgs.nixlore.dev>
In-Reply-To: <311189.rc1676291303@nixpkgs.nixlore.dev>
References: <311189@nixpkgs.nixlore.dev> <311189.rc1676291303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311189#discussion_r1676801194
X-GitHub-Login: JohnRTitor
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


> Does the Wayland module provide a graphical interface that we can wait for? The test relies on the command `machine.wait_for_window("LocalSend", 10)`. If the same functionality can be tested using Wayland, then I would also prefer to use Wayland instead of X11 for the test, but if I remember correctly, the Wayland module sets up a headless VM.

Exactly my point. I do not see it as a requirement to merge, but if @Pandapip1 would like to send a patch I am happy to commit it for you.
