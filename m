From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linkding: init at 1.36.0
Date: Fri, 06 Dec 2024 08:16:54 +0000
Message-ID: <341963.rc1872793864@nixpkgs.nixlore.dev>
In-Reply-To: <341963.patch.ab7e027b6ef1@nixpkgs.nixlore.dev>
References: <341963@nixpkgs.nixlore.dev> <341963.patch.ab7e027b6ef1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341963#discussion_r1872793864
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/web-apps/linkding/defaults.nix b/nixos/tests/web-apps/linkding/defaults.nix
> @@ -0,0 +1,19 @@
> [...]
> +    name = "linkding-defaults";
> +
> +    nodes."${nodeName}" = {
> +      services.linkding.enable = true;
> +    };
> +
> +    testScript = ''
> +      ${nodeName}.wait_for_unit("linkding.service")

Would also be good to request "/" or some other path, just to make sure it responds to requests too
