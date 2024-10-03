From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] darwin: change the SDK pattern, update the SDKs, and update source releases
Date: Thu, 03 Oct 2024 12:43:43 +0000
Message-ID: <346043.rc1786156963@nixpkgs.nixlore.dev>
In-Reply-To: <346043.patch.556790248f75@nixpkgs.nixlore.dev>
References: <346043@nixpkgs.nixlore.dev> <346043.patch.556790248f75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346043#discussion_r1786156963
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/apple-sdk/common/process-stubs.nix b/pkgs/by-name/ap/apple-sdk/common/process-stubs.nix
> @@ -0,0 +1,44 @@
> [...]
> +          end
> +          | .main_library.reexported_libraries[].names[] |= select([.] | inside($libs) | not)
> +        ' usr/lib/$libSystem > usr/lib/$libSystem~
> +        mv usr/lib/$libSystem~ usr/lib/$libSystem
> +      done
> +
> +      # Rewrite the text-based stubs to v4 using `tapi`. This ensures a consistent format between SDK versions.
> +      # tbd-v4 also drops certain elements that are no longer necessary (such as GUID lists).

Why not `tbd-v5`?
