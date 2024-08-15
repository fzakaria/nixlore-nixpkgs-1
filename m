From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kanata: test enabling kanata using nixos-rebuild switch
Date: Thu, 15 Aug 2024 12:12:29 +0000
Message-ID: <333955.rc1718319939@nixpkgs.nixlore.dev>
In-Reply-To: <333955.rc1717570991@nixpkgs.nixlore.dev>
References: <333955@nixpkgs.nixlore.dev> <333955.rc1717570991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333955#discussion_r1718319939
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/kanata.nix b/nixos/tests/kanata.nix
> @@ -0,0 +1,34 @@
> [...]
> +    };
> +  };
> +
> +  testScript = ''
> +    machine.wait_for_unit("default.target")
> +
> +    with subtest("enabling kanata at runtime, i.e., nixos-rebuild switch"):
> +      machine.succeed("/run/current-system/specialisation/withKanata/bin/switch-to-configuration switch")

> Then this should be definitely a comment otherwise the next person is going to ask the themselves the same question.

Good idea.  I have added a comment.


> I think we should wait for a respone from someone that maintains systemd to not collect a known failing test which then just sits around and is broken.

I have linked this PR in https://github.com/NixOS/nixpkgs/issues/334017 and pinged @Nixos/Systemd and @nikstur (author of `sysinit-reactivation.target`) there.
