From: "theobori" <theobori@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdftricks: init at 0.4.1
Date: Sun, 02 Feb 2025 19:30:25 +0000
Message-ID: <378896.c2629524576@nixpkgs.nixlore.dev>
In-Reply-To: <378896@nixpkgs.nixlore.dev>
References: <378896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378896#issuecomment-2629524576
X-GitHub-Login: theobori
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I tried to compress a PDF with this but I got an error, that `gs` was not found.
> 
> This fixed it for me:
> 
> ```diff
> diff --git a/pkgs/by-name/pd/pdftricks/package.nix b/pkgs/by-name/pd/pdftricks/package.nix
> index 35435af47a93..2fc9a6e263bf 100644
> --- a/pkgs/by-name/pd/pdftricks/package.nix
> +++ b/pkgs/by-name/pd/pdftricks/package.nix
> @@ -44,6 +44,11 @@ stdenv.mkDerivation (finalAttrs: {
>      ghostscript
>    ];
>  
> +  postInstall = ''
> +    wrapProgram $out/bin/com.github.muriloventuroso.pdftricks \
> +      --prefix PATH : ${lib.makeBinPath [ ghostscript ]}
> +  '';
> +
>    dontUseCmakeConfigure = true;
>  
>    meta = {
> ```

Actually, I had added this exact code in the postInstall phase, then I checked this https://github.com/muriloventuroso/pdftricks/blob/3bd06c113176b78845ca5bcbe090f4568a95efff/com.github.muriloventuroso.pdftricks.yml#L43-L72, so I naively thought it would only remove every binaries and only use the library... But it seems to use some of them :smile:.
