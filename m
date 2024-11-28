From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] steamvr: init
Date: Thu, 28 Nov 2024 22:00:55 +0000
Message-ID: <341095.rc1862716157@nixpkgs.nixlore.dev>
In-Reply-To: <341095.patch.972b1348dad9@nixpkgs.nixlore.dev>
References: <341095@nixpkgs.nixlore.dev> <341095.patch.972b1348dad9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341095#discussion_r1862716157
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchsteam/default.nix b/pkgs/build-support/fetchsteam/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +        # From DepotDownloader help:
> +        #   -loginid <#> - a unique 32-bit integer Steam LogonID in decimal, required if running multiple instances of DepotDownloader concurrently.
> +        # We are running multiple instances of DepotDownloader concurrently, so this is required.
> +        # Setting this to the manifest mod 2^32 will almost always result in a deterministic unique value.
> +        # Nix doesn't have a builtin for mod, so we have to do it manually.
> +        toString (manifest - (manifest / 4294967295) * 4294967295)
> +      } \
> +      -dir $out

```suggestion
    flagsArray=("-dir" "$out")
    
    concatTo flagsArray DEPOT_DOWNLOADER_ARGS 

    DepotDownloader "${flags[@]}"
```
