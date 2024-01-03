From: "christoph-heiss" <christoph-heiss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nixosTests.sourcehut: implement proper integration testing
Date: Wed, 03 Jan 2024 18:10:53 +0000
Message-ID: <271324.rc1440758381@nixpkgs.nixlore.dev>
In-Reply-To: <271324.rc1440600378@nixpkgs.nixlore.dev>
References: <271324@nixpkgs.nixlore.dev> <271324.rc1440600378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271324#discussion_r1440758381
X-GitHub-Login: christoph-heiss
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

> Should we integrate the fix as part of this PR or as a separate one?

To be honest, I'd just integrate it as part of this PR. It uncovered this bug and more-or-less depends on the fix to properly work, so I don't see why not. :+1: 

> That was my original intention, but since you already did the heavylifting...

I just investigated it, since it broke the testsuite on my machine as a whole, i.e. if would not even get as far as the above workaround. Didn't want to step on anyones toe, though.
