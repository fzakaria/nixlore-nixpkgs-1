From: "Jappie3" <Jappie3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kanidm: add extraJsonFile option
Date: Tue, 04 Feb 2025 20:36:28 +0000
Message-ID: <376490.rc1941861712@nixpkgs.nixlore.dev>
In-Reply-To: <376490.rc1941747580@nixpkgs.nixlore.dev>
References: <376490@nixpkgs.nixlore.dev> <376490.rc1941747580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376490#discussion_r1941861712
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

could you give an example of what you mean by this? I tried the following & this seems fine:

```bash
# 2 files with json in them
$> jq . *
{
  "h": {
    "foo": [
      "bar",
      "baz",
      "bal"
    ]
  }
}
{
  "fiz": [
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

# merging them
$> jq -s '.[0] * .[1]' 1 2
{
  "h": {
    "foo": [
      "bar",
      "baz",
      "bal"
    ]
  },
  "fiz": [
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
