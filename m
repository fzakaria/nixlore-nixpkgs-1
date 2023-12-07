From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Ensure all jobset attributes evaluate, and check that in CT
Date: Thu, 07 Dec 2023 00:45:16 +0000
Message-ID: <269356.rc1418165485@nixpkgs.nixlore.dev>
In-Reply-To: <269356.rc1414468423@nixpkgs.nixlore.dev>
References: <269356@nixpkgs.nixlore.dev> <269356.rc1414468423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269356#discussion_r1418165485
X-GitHub-Login: infinisil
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

For now we don't need this though, there's only a single task. And the one you commented out for the future doesn't depend on it either. In fact, both of them are just derivations, so we can just use Nix itself to run them in parallel! The comment about these tasks running "outside of nix-build" doesn't seem to apply.
