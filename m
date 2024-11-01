From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apptainer, singularity: deprecate workarounds for vendorHash overriding
Date: Fri, 01 Nov 2024 07:47:51 +0000
Message-ID: <352756.rc1825546912@nixpkgs.nixlore.dev>
In-Reply-To: <352756.patch.016a24e4dc5c@nixpkgs.nixlore.dev>
References: <352756@nixpkgs.nixlore.dev> <352756.patch.016a24e4dc5c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352756#discussion_r1825546912
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/singularity/generic.nix b/pkgs/applications/virtualization/singularity/generic.nix
> @@ -14,8 +14,8 @@
>  }:
>  
>  let
> -  # Workaround for vendor-related attributes not overridable (#86349)
> -  # should be removed when the issue is resolved
> +  # Backward compatibility layer for the obsolete workaround of #86349
> +  # TODO(@ShamrockLee): Remove after the Nixpkgs 23.11 branch-off.

```suggestion
  # Backward compatibility layer for the obsolete workaround of #86349
  # making vendor-related attributes overridable.
  # TODO(@ShamrockLee): Remove after the Nixpkgs 24.11 branch-off.
```
