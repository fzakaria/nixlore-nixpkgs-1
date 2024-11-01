From: "fsnkty" <fsnkty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/glances: init
Date: Fri, 01 Nov 2024 07:47:25 +0000
Message-ID: <303320.rc1825546586@nixpkgs.nixlore.dev>
In-Reply-To: <303320.rc1825342607@nixpkgs.nixlore.dev>
References: <303320@nixpkgs.nixlore.dev> <303320.rc1825342607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303320#discussion_r1825546586
X-GitHub-Login: fsnkty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/glances.nix b/nixos/tests/glances.nix
> @@ -0,0 +1,36 @@
> [...]
> +      };
> +  };
> +
> +  testScript = ''
> +    machine_default.start()
> +    machine_default.wait_for_unit("glances.service")
> +    machine_default.wait_for_open_port(61208)
> +

no sorry I'm yet to properly look into the testing system myself this is just a thought that came up from looking over glances myself, thought the ability to monitor another instance was neat and that it was unique enough a use case to justify another test, though there are certainly more reasonable tests to make theres no real need to get held up on them. a nice to have.
