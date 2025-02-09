From: "Jappie3" <Jappie3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kanidm: add extraJsonFile option
Date: Sun, 09 Feb 2025 17:32:40 +0000
Message-ID: <376490.rc1948155344@nixpkgs.nixlore.dev>
In-Reply-To: <376490.rc1941747580@nixpkgs.nixlore.dev>
References: <376490@nixpkgs.nixlore.dev> <376490.rc1941747580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376490#discussion_r1948155344
X-GitHub-Login: Jappie3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/kanidm.nix b/nixos/modules/services/security/kanidm.nix
> @@ -182,6 +182,12 @@ let
>          fi
>        '';
> 
> +  finalJson =
> +    if cfg.provision.extraJsonFile != null then
> +      "<(${lib.getExe pkgs.jq} -s '.[0] * .[1]' ${provisionStateJson} ${cfg.provision.extraJsonFile})"

just took another shot at this & now I see what you mean:

```bash
$> jq . *
{
  "h": [
    {
      "foo": [
        "bar",
        "baz",
        "bal"
      ]
    },
    {
      "bla": "h"
    }
  ]
}
{
  "h": [
    {
      "buzz": "aoeu",
      "1": "2"
    },
    {
      "nix": "os",
      "gnu": "linux"
    }
  ]
}

# trying to merge them
$> jq -s '.[0] * .[1]' 1 2
{
  "h": [
    {
      "buzz": "aoeu",
      "1": "2"
    },
    {
      "nix": "os",
      "gnu": "linux"
    }
  ]
}
```

I have no clue how to fix this, but I fear that I might need to write a small python script for this...
