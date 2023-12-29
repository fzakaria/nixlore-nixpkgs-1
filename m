From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/pam: Add option for ssh-agent auth's trusted authorized_keys files
Date: Fri, 29 Dec 2023 23:22:01 +0000
Message-ID: <277620.rc1438439789@nixpkgs.nixlore.dev>
In-Reply-To: <277620.patch.9ed1423dcf61@nixpkgs.nixlore.dev>
References: <277620@nixpkgs.nixlore.dev> <277620.patch.9ed1423dcf61@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277620#discussion_r1438439789
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
> @@ -1031,6 +1031,24 @@ in
> [...]
> +          the keys that will be trusted by the `pam_ssh_agent_auth` module.
> +
> +          The following patterns are expanded when interpreting the path:
> +          - `%f` and `%H` respectively expand to the fully-qualified and short hostname ;
> +          - `%u` expands to the username ;
> +          - `~` or `%h` expands to the user's home directory.
> +
> +          **NOTE: Trusting `authorized_keys` files in the user's home directory is an insecure configuration.**

FYI, there's a special syntax for `note`, `warning`, etc. in the manual:

```md
::: {.note}
Trusting `authorized_keys` files in the user's home directory is an insecure configuration.
:::
```
