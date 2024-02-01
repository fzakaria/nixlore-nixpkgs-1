From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Add `types.attrTag`
Date: Thu, 01 Feb 2024 06:20:31 +0000
Message-ID: <284551.rc1473844659@nixpkgs.nixlore.dev>
In-Reply-To: <284551.patch.f35468653682@nixpkgs.nixlore.dev>
References: <284551@nixpkgs.nixlore.dev> <284551.patch.f35468653682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284551#discussion_r1473844659
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/option-types.section.md b/nixos/doc/manual/development/option-types.section.md
> @@ -279,6 +282,67 @@ Submodules are detailed in [Submodule](#section-option-types-submodule).
> [...]
> +        };
> +      };
> +      ignore = mkOption {
> +        description = "Drop the packet without sending anything back.";
> +        type = submodule {};
> +      };
> +    }
> +    ```

An example of possible values for an option of this type would be helpful.

My best guess would be that it allows
```nix
{ bounce.errorMessage = "foo bar"; }
```
and
```
{ ignore = {}; }
```
?
