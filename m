From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mimikatz: init at 2.2.0-20220919
Date: Mon, 04 Mar 2024 16:18:22 +0000
Message-ID: <287796.rc1511426353@nixpkgs.nixlore.dev>
In-Reply-To: <287796.patch.265d45675767@nixpkgs.nixlore.dev>
References: <287796@nixpkgs.nixlore.dev> <287796.patch.265d45675767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287796#discussion_r1511426353
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/mimikatz/package.nix b/pkgs/by-name/mi/mimikatz/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +  meta = {
> +    homepage = "https://github.com/gentilkiwi/mimikatz";
> +    description = "A little tool to play with Windows security";
> +    license = with lib.licenses; [ cc-by-40 ];
> +    maintainers = with lib.maintainers; [ d3vil0p3r ];
> +    platforms = lib.platforms.all;
> +  };

Since you are picking a precompiled artifact, containing only binary files (except by a README), you should add:

```suggestion
    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
  };
```
