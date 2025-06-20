From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fastchess: init at 1.4.0-alpha
Date: Fri, 20 Jun 2025 07:46:40 +0000
Message-ID: <418338.c2990157677@nixpkgs.nixlore.dev>
In-Reply-To: <418338@nixpkgs.nixlore.dev>
References: <418338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418338#issuecomment-2990157677
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I think is better to do this :
> 
> What is
> 
> ```
>   postPatch = ''
>     substituteInPlace app/Makefile \
>       --replace "-march=native" "-march=x86-64"
>   '';
> ```
> 
> `-march=native` will be ignored by cc wrapper, so it's fine not to replace it. But how does `-march=x86-64` make sense on other architectures?

Hi,

I was just about to ask for additional advice.
Because my approach does suppress warnings, but it's limited on x86_64

Is probably better @Zirconium419122

To remove this part : (Have just add this for remove warning)

```
postPatch = ''
    substituteInPlace app/Makefile \
      --replace "-march=native" "-march=x86-64"
  '';
```

Best Regards
