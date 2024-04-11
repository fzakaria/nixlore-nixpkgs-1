From: "greg-hellings" <greg-hellings@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fyne: init at 2.5.0
Date: Thu, 11 Apr 2024 15:47:00 +0000
Message-ID: <303010.c2050001591@nixpkgs.nixlore.dev>
In-Reply-To: <303010@nixpkgs.nixlore.dev>
References: <303010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303010#issuecomment-2050001591
X-GitHub-Login: greg-hellings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> builds for me with this patch
> 
> ```
> @@ -48,15 +47,10 @@ buildGoModule rec {
>    doCheck = true;
>  
>    preCheck = ''
> -    OLD_DIR=$PWD
>      export HOME=$(mktemp -d)
>      cd $HOME
>    '';
>  
> -  preInstall = ''
> -    if [ -n "$OLD_DIR" ]; then cd "$OLD_DIR"; fi
> -  '';
> -
>    meta = with lib; {
>      homepage = "https://fyne.io";
>      description = "A GUI library and tools for golang";
> ```

@kirillrdy Yeah, upon further inspection, it builds successfully with all those options because the `cd $HOME` causes it to just skip running all the tests. So... back to the drawing board to figure out why it can't do the things with current tests!
