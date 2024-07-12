From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] codecrafters-cli: init at 29
Date: Fri, 12 Jul 2024 10:11:34 +0000
Message-ID: <318847.rc1675635157@nixpkgs.nixlore.dev>
In-Reply-To: <318847.patch.fc2c161fe68e@nixpkgs.nixlore.dev>
References: <318847@nixpkgs.nixlore.dev> <318847.patch.fc2c161fe68e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318847#discussion_r1675635157
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/codecrafters-cli/package.nix b/pkgs/by-name/co/codecrafters-cli/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +    repo = "cli";
> +    rev = "v${version}";
> +    hash = "sha256-h8W9MHKnJCktVn8ZL3agSD7PcihF3Ow/KEElSIPUPlM=";
> +  };
> +
> +  vendorHash = "sha256-TQcxzfiqKeCQZUKLHnPjBa/0WsYJhER3fmr4cRGFknw=";
> +
> +  nativeBuildInputs = [git];

Looks like it expects `git` from `PATH`, try to `wrapProgram` it (in `makeWrapper`) in `postFixup`. `git`seems not needed in `nativeBuildInputs`.
