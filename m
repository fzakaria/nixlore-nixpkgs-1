From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] steamvr: init
Date: Thu, 28 Nov 2024 22:12:23 +0000
Message-ID: <341095.rc1862721802@nixpkgs.nixlore.dev>
In-Reply-To: <341095.patch.bf942b579758@nixpkgs.nixlore.dev>
References: <341095@nixpkgs.nixlore.dev> <341095.patch.bf942b579758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341095#discussion_r1862721802
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/steamvr/linux.nix b/pkgs/by-name/st/steamvr/linux.nix
> @@ -0,0 +1,148 @@
> [...]
> +
> +  installPhase = ''
> +    mkdir -p $out
> +    for src in $srcs; do
> +      rsync -a $src/ $out/
> +    done
> +  '';
> +}

```suggestion
  meta = {
    # Binaries require glibc
    broken = !stdenv.hostPlatform.isGnu;
    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
  };
}
```
