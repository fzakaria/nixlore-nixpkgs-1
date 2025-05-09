From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/test-driver: allow assigning other vsock number ranges
Date: Fri, 09 May 2025 16:38:40 +0000
Message-ID: <405508.rc2082071500@nixpkgs.nixlore.dev>
In-Reply-To: <405508.patch.b8b86834b74b@nixpkgs.nixlore.dev>
References: <405508@nixpkgs.nixlore.dev> <405508.patch.b8b86834b74b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405508#discussion_r2082071500
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/testing/nodes.nix b/nixos/lib/testing/nodes.nix
> @@ -84,6 +84,21 @@ in
> [...]
>        };
> +      vsockOffset = mkOption {
> +        default = 2;
> +        type = types.ints.between 2 4294967296;
> +        description = ''
> +          By default this assigns vsock numbers starting at 3 to the nodes.
> +          On e.g. large builders used by multiple people, this would cause conflicts
> +          between multiple users doing interactive debugging.

```suggestion
          This field is only relevant when multiple users run the (interactive) 
          driver outside the sandbox and with the SSH backdoor activated.
          The typical symptom for this being a problem are error messages like this:
          `vhost-vsock: unable to set guest cid: Address already in use`
```
