From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bulk_extractor: init at 2.0.6
Date: Sun, 21 Jan 2024 23:24:03 +0000
Message-ID: <277945.rc1461206770@nixpkgs.nixlore.dev>
In-Reply-To: <277945.patch.01d482f26acd@nixpkgs.nixlore.dev>
References: <277945@nixpkgs.nixlore.dev> <277945.patch.01d482f26acd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277945#discussion_r1461206770
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bu/bulk_extractor/package.nix b/pkgs/by-name/bu/bulk_extractor/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +    '';
> +    mainProgram = "bulk_extractor";
> +    homepage = "https://github.com/simsong/bulk_extractor";
> +    downloadPage = "http://downloads.digitalcorpora.org/downloads/bulk_extractor/";
> +    changelog = "https://github.com/simsong/bulk_extractor/blob/v${finalAttrs.version}/ChangeLog";
> +    maintainers = with maintainers; [ d3vil0p3r ];
> +    platforms = with platforms; linux;
> +    license = licenses.mit;

This code seems to be under all sorts of licenses, where every single file specifies the license in it's header.

Not sure if the `openssl` token will collide with the other `openssl` token from the package imports under the `with licenses` statement.

```suggestion
    license = with licenses; [
      mit
      cpl10
      gpl3Only
      lgpl21Only
      lgpl3Only
      openssl
    ];
```
