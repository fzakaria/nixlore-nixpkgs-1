From: "zh4ngx" <zh4ngx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appimageTools: passthru postExtract option to wrapType2
Date: Wed, 23 Apr 2025 21:59:29 +0000
Message-ID: <399356.c2825587673@nixpkgs.nixlore.dev>
In-Reply-To: <399356@nixpkgs.nixlore.dev>
References: <399356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399356#issuecomment-2825587673
X-GitHub-Login: zh4ngx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So, regarding the example you linked:
> 
> ```nix
>   appimageContents = appimageTools.extractType2 {
>     inherit version pname src;
>   };
> in
> appimageTools.wrapType2 {
>   inherit pname version src;
> 
>   postExtract = ''
>     substituteInPlace $out/beepertexts.desktop --replace-fail "AppRun" "beeper"
>   '';
> 
>   extraInstallCommands = ''
>     install -Dm 644 ${appimageContents}/beepertexts.desktop -t $out/share/applications/
>   '';
> ```
> 
> I don't get how the substitute has any effect. appimageContents does not depend on the postExtract value.

You are totally right - I noticed this and fixed in this [merged commit](https://github.com/zh4ngx/nixpkgs/blob/9b5e54fa653ad6ce03edb1c162aeea41dba64e98/pkgs/by-name/be/beeper/package.nix)
