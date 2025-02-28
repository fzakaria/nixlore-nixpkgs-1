From: "matdibu" <matdibu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rasdaemon: 0.8.0 -> 0.8.2
Date: Fri, 28 Feb 2025 09:11:36 +0000
Message-ID: <369375.rc1975066700@nixpkgs.nixlore.dev>
In-Reply-To: <369375.rc1957511172@nixpkgs.nixlore.dev>
References: <369375@nixpkgs.nixlore.dev> <369375.rc1957511172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369375#discussion_r1975066700
X-GitHub-Login: matdibu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/rasdaemon/package.nix b/pkgs/by-name/ra/rasdaemon/package.nix
> @@ -1,65 +1,82 @@
> [...]
> -    rev = "v${version}";
> -    sha256 = "sha256-BX3kc629FOh5cnD6Sa/69wKdhmhT3Rpz5ZvhnD4MclQ=";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-veaqAbSJvoUzkn1OLYY3t3y9Bh8dzuenpLGO2yz/yaM=";
>    };
>  
>    patches = [
> +    # these 3 patches fix nixosTests.rasdaemon for v0.8.2

```
machine # [   37.960110] rasdaemon[692]: wait_access failed, /sys/kernel/debug/tracing/instances/rasdaemon/events/cxl/cxl_poison/format not created in 30000 ms
machine # [   37.961758] rasdaemon[692]: rasdaemon: wait_access failed, /sys/kernel/debug/tracing/instances/rasdaemon/events/cxl/cxl_poison/format not created in 30000 ms
machine # [   37.963206] rasdaemon[692]: rasdaemon: Can't get cxl:cxl_poison traces: Operation not permitted
machine # [   37.964146] rasdaemon[692]: rasdaemon: Can't get traces from cxl:cxl_poison
machine # [   37.964941] rasdaemon[692]: Can't get traces from cxl:cxl_poison
```
the same error appears for:
* `cxl:cxl_aer_uncorrectable_error`
* `cxl:cxl_aer_correctable_error`
* `cxl:cxl_overflow`
* `cxl:cxl_generic_event`
* `cxl:cxl_general_media`
* `cxl:cxl_dram`
* `cxl:memory_module`

which comes up to a total timeout of `30s * 8 = 240s`
seeings as `test script finished in 268.35s`, that checks out

I'll see if I can make it skip CXL during the tests, I'm not a fan of waiting and hoping for `wait_until_succeeds` to finish
