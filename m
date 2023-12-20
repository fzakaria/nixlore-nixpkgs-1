From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] service buildkite-agent: make it possible add groups to agent users
Date: Wed, 20 Dec 2023 11:02:19 +0000
Message-ID: <273937.rc1432572664@nixpkgs.nixlore.dev>
In-Reply-To: <273937.patch.aeeb655646bf@nixpkgs.nixlore.dev>
References: <273937@nixpkgs.nixlore.dev> <273937.patch.aeeb655646bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273937#discussion_r1432572664
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/buildkite-agents.nix b/nixos/modules/services/continuous-integration/buildkite-agents.nix
> @@ -35,6 +35,12 @@ let
>          type = lib.types.str;
>        };
>  
> +      extraGroups = lib.mkOption {
> +        default = [ "keys" ];
> +        description = lib.mdDoc "The groups the buildkite-agent user should belong to";

```suggestion
        description = lib.mdDoc "Groups the user for this buildkite agent should belong to";
```

Slight rewording, and making it clearer there's multiple users used (`buildkite-agent-${name}`)
