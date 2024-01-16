From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] simulide: init at 0.4.15-SR10
Date: Tue, 16 Jan 2024 23:46:34 +0000
Message-ID: <273641.rc1454212471@nixpkgs.nixlore.dev>
In-Reply-To: <273641.patch.4745b5edf3b7@nixpkgs.nixlore.dev>
References: <273641@nixpkgs.nixlore.dev> <273641.patch.4745b5edf3b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273641#discussion_r1454212471
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/simulide/default.nix b/pkgs/applications/science/electronics/simulide/default.nix
> @@ -0,0 +1,82 @@
> [...]
> +  version = "${version}-${release}";
> +
> +  src = fetchbzr {
> +    url = "https://code.launchpad.net/~arcachofo/simulide/${branch}";
> +    inherit rev sha256;
> +  };
> +
> +  postPatch = ''

```suggestion
  postPatch = ''
    # GCC 13 needs this header explicitly included
    sed -i src/gpsim/value.h -e '1i #include <cstdint>'
    sed -i src/gpsim/modules/watchdog.h -e '1i #include <cstdint>'
```
