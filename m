From: "szaffarano" <szaffarano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: lldb_19
Date: Sun, 09 Feb 2025 20:00:41 +0000
Message-ID: <380196.c2646561443@nixpkgs.nixlore.dev>
In-Reply-To: <380196@nixpkgs.nixlore.dev>
References: <380196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380196#issuecomment-2646561443
X-GitHub-Login: szaffarano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Conversation aside (though I find it interesting and relevant fwiw), does anyone know how to fix it? lldb is a dependency of jetbrains ides, so they are broken atm.
> 
> A workaround for it is to disable the broken symlink checking behavior:
> 
>   nixpkgs.overlays = [
>     (final: prev: {
>       lldb = prev.lldb.overrideAttrs {
>        dontCheckForBrokenSymlinks = true;
>       };
>     })
>   ];
> 
> (I only tested it for other packages, and lldb is taking a while to build locally)

☝ this workaround worked for me, thanks a lot @gepbird
