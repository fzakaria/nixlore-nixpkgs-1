From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Ensure all jobset attributes evaluate, and check that in CT
Date: Thu, 07 Dec 2023 02:40:15 +0000
Message-ID: <269356.rc1418240545@nixpkgs.nixlore.dev>
In-Reply-To: <269356.rc1414468423@nixpkgs.nixlore.dev>
References: <269356@nixpkgs.nixlore.dev> <269356.rc1414468423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269356#discussion_r1418240545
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

I have rolled back to before the point where the top-level entry point was added.  I've also linked this comment here:

- https://github.com/NixOS/nixpkgs/issues/272591

so we don't lose this feedback.
