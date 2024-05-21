From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] duplicacy-web init at 1.8.1
Date: Tue, 21 May 2024 19:36:51 +0000
Message-ID: <311512.rc1608863921@nixpkgs.nixlore.dev>
In-Reply-To: <311512.patch.83a5a74acdc8@nixpkgs.nixlore.dev>
References: <311512@nixpkgs.nixlore.dev> <311512.patch.83a5a74acdc8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311512#discussion_r1608863921
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/du/duplicacy-web/package.nix b/pkgs/by-name/du/duplicacy-web/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  meta = with lib; {
> +    homepage = "https://duplicacy.com";
> +    description = "A new generation cloud backup tool with web-based GUI";
> +    platforms = platforms.linux;
> +    license = licenses.unfree;
> +    maintainers = [ maintainers.DogeRam1500 ];
> +    downloadPage = "https://duplicacy.com/download.html";
> +  };

Unfree binaries sourced from built native code must have its source provenance set
```suggestion
    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
  };
```
