From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Ensure all jobset attributes evaluate, and check that in CT
Date: Tue, 05 Dec 2023 14:07:36 +0000
Message-ID: <269356.rc1415671147@nixpkgs.nixlore.dev>
In-Reply-To: <269356.rc1414468423@nixpkgs.nixlore.dev>
References: <269356@nixpkgs.nixlore.dev> <269356.rc1414468423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269356#discussion_r1415671147
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/tests/tasks.nix b/tests/tasks.nix
> @@ -0,0 +1,67 @@
> [...]
> +          .PHONY: ${name}
> +          default: ${name}
> +          ${name}:
> +          ${lib.concatStringsSep "\n"
> +            (map (line: if line=="" then "" else "\t${line}")
> +              (lib.splitString "\n" val))}
> +          '')
> +        targets)}

I agree with @infinisil, and logic like this, if we need it, should go in its own function (`lib.generators`?) and have tests.
Non-trivial test support code needs tests, just like any other code.
