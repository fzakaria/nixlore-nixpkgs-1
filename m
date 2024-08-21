From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] xen: code quality updates and generic patch deduplication
Date: Wed, 21 Aug 2024 10:15:18 +0000
Message-ID: <333948.rc1724806615@nixpkgs.nixlore.dev>
In-Reply-To: <333948.patch.70ff32c47bea@nixpkgs.nixlore.dev>
References: <333948@nixpkgs.nixlore.dev> <333948.patch.70ff32c47bea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333948#discussion_r1724806615
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/xen/generic/default.nix b/pkgs/applications/virtualization/xen/generic/default.nix
> @@ -132,37 +137,93 @@ let
> [...]
> +    # Finish the deployment by concatnating the list of commands together.
> +    lib.strings.concatLines (
> +      # The double map functions create a list of lists. Flatten it so we can concatnate it.
> +      lib.lists.flatten (
> +        # Iterate on each pre-fetched source.
> +        builtins.map (
> +          source:
> +          # Iterate on each path.

```suggestion
          # Iterate on each available patch.
```
