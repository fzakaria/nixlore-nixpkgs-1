From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syncthingtray: add xdg-utils to PATH
Date: Sun, 17 Dec 2023 07:36:16 +0000
Message-ID: <273829.c1859062307@nixpkgs.nixlore.dev>
In-Reply-To: <273829@nixpkgs.nixlore.dev>
References: <273829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273829#issuecomment-1859062307
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes that's also better.

On Fri, Dec 15, 2023 at 04:37:59PM -0800, V wrote:
> @deviant commented on this pull request.
> 
> 
> 
> > @@ -95,6 +96,8 @@ stdenv.mkDerivation (finalAttrs: {
>      ++ lib.optionals (!webviewSupport) ["-DWEBVIEW_PROVIDER:STRING=none"]
>    ;
>  
> +  qtWrapperArgs = [ "--prefix PATH : ${lib.makeBinPath [ xdg-utils ]}" ];
> 
> Could do, but IMO this makes it less readable for no real gain given there's only one package being added to the path. How about the following instead:
> 
> ```nix
>   qtWrapperArgs = [
>     "--prefix PATH : ${lib.makeBinPath [ xdg-utils ]}"
>   ];
> ```
> 
> -- 
> Reply to this email directly or view it on GitHub:
> https://github.com/NixOS/nixpkgs/pull/273829#discussion_r1428612175
> You are receiving this because your review was requested.
> 
> Message ID: ***@***.***>
