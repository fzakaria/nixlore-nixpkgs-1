From: "nessdoor" <nessdoor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nixosTests.sourcehut: implement proper integration testing
Date: Wed, 03 Jan 2024 22:50:15 +0000
Message-ID: <271324.rc1441059111@nixpkgs.nixlore.dev>
In-Reply-To: <271324.rc1440600378@nixpkgs.nixlore.dev>
References: <271324@nixpkgs.nixlore.dev> <271324.rc1440600378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271324#discussion_r1441059111
X-GitHub-Login: nessdoor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/sourcehut/git.nix b/nixos/tests/sourcehut/git.nix
> @@ -0,0 +1,98 @@
> [...]
> +             IdentityFile = ~/.ssh/id_rsa
> +      '';
> +    in
> +    ''
> +      start_all()
> +      machine.wait_for_unit("multi-user.target")
> +      # For some reason, OpenSSH fails to start on boot with code 226/NAMESPACE
> +      machine.systemctl("start sshd.service")

Oh no no no, you didn't step on anybody's toes, I'm in fact happy to not be the only one working on this thing! I'll integrate your changes immediately, then.
