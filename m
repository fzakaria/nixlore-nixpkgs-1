From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doc/manual: init chapter on fhs binaries
Date: Wed, 15 Nov 2023 07:39:33 +0000
Message-ID: <264433.rc1393772597@nixpkgs.nixlore.dev>
In-Reply-To: <264433.patch.48dbb2ae90be@nixpkgs.nixlore.dev>
References: <264433@nixpkgs.nixlore.dev> <264433.patch.48dbb2ae90be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264433#discussion_r1393772597
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/configuration/fhs.chapter.md b/nixos/doc/manual/configuration/fhs.chapter.md
> @@ -0,0 +1,199 @@
> [...]
> +$ source ~/some-venv/bin/activate
> +$ python
> +>>> import zmq
> +...
> +ImportError: libstdc++.so.6: cannot open shared object file: No such file or directory
> +```
> +
> +A more complex scenario may be handled using ad hoc Nix shells:

Thinking about it more, that stuff is really not about NixOS. The only NixOS-specific aspect is the config setting. It would be more sensible in terms of information architecture to move the technical explanation to the Nixpkgs manual and show this example with the shell, and keep this section in the NixOS manual but only refer to the Nixpkgs bit with a brief summary, and point users to the `nix-ld` option.
