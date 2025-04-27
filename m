From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tzupdate: Fix reference to non-existing attribute
Date: Sun, 27 Apr 2025 11:04:07 +0000
Message-ID: <402226.rc2062594807@nixpkgs.nixlore.dev>
In-Reply-To: <402226.patch.fdf05e499174@nixpkgs.nixlore.dev>
References: <402226@nixpkgs.nixlore.dev> <402226.patch.fdf05e499174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402226#discussion_r2062594807
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/tzupdate.nix b/nixos/tests/tzupdate.nix
> @@ -0,0 +1,22 @@
> [...]
> +  # - Assert that the time zone changes appropriately
> +  nodes.${clientNodeName} = {
> +    services.tzupdate.enable = true;
> +  };
> +
> +  testScript = ''
> +    start_all()
> +    ${clientNodeName}.wait_for_unit("multi-user.target")

To solve a bit the TODOs above, how about we'd `wait_for_unit('tzupdate.service')`, and then at least print:

```
timedatectl show --property=Timezone --value
```

Instead of creating a server node, I'd aim towards running this node in a well-defined proxy that would make the timezone be predictable. Do you think that'd work?
