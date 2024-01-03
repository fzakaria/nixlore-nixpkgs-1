From: "nessdoor" <nessdoor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nixosTests.sourcehut: implement proper integration testing
Date: Wed, 03 Jan 2024 16:58:52 +0000
Message-ID: <271324.rc1440681114@nixpkgs.nixlore.dev>
In-Reply-To: <271324.rc1440600378@nixpkgs.nixlore.dev>
References: <271324@nixpkgs.nixlore.dev> <271324.rc1440600378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271324#discussion_r1440681114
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

> this shouldn't make it into the testsuite anyway, IMO

Yes, absolutely, but the price to pay would have been an incomplete test suite, as the lack of SSH made it impossible to stimulate the system any further. I reproduced the issue on one of my servers right at the first configuration switch, so I knew this was a bug that had to be solved.

> This could (or rather: should?) be solved by ensuring the directory exists, by using `systemd.tmpfiles`.

It _should_ be solved, and I 100% agree with you on the solution. Should we integrate the fix as part of this PR or as a separate one? That was my original intention, but since you already did the heavylifting...
