From: "litchipi" <litchipi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ifm: init at 4.0.2
Date: Fri, 19 Jul 2024 10:28:42 +0000
Message-ID: <328205.rc1684181081@nixpkgs.nixlore.dev>
In-Reply-To: <328205.rc1683343646@nixpkgs.nixlore.dev>
References: <328205@nixpkgs.nixlore.dev> <328205.rc1683343646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328205#discussion_r1684181081
X-GitHub-Login: litchipi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/ifm.nix b/nixos/tests/ifm.nix
> @@ -0,0 +1,25 @@
> [...]
> +    };
> +  };
> +
> +  testScript = ''
> +    start_all()
> +    server.wait_for_unit("ifm.service")
> +    server.wait_for_open_port(9001)
> +    server.succeed("curl --fail http://localhost:9001")

Took me a while, but I think I have something satisfying now :smiley:
