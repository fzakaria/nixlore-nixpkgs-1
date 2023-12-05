From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Ensure all jobset attributes evaluate, and check that in CT
Date: Tue, 05 Dec 2023 20:22:28 +0000
Message-ID: <269356.rc1416236891@nixpkgs.nixlore.dev>
In-Reply-To: <269356.rc1414468423@nixpkgs.nixlore.dev>
References: <269356@nixpkgs.nixlore.dev> <269356.rc1414468423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269356#discussion_r1416236891
X-GitHub-Login: ghost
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

> Why generate a makefile?

Parallelism.

`make -j` is the simplest tool that knows how to run tasks with dependencies in parallel.

Our ofborg-driven CT is already parallel, so if the single-entry-point tests are run serially any attempt to migrate the existing tests to the new entry point will cause a major usability regression.

Note that these twelve lines of code replace *far* more than twelve lines of code in https://github.com/nixos/ofborg
