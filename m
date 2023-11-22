From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] axis2: 1.7.9 -> 1.8.2, tomcat10: 10.0.27 -> 10.1.15, tomcat9: 9.0.75 -> 9.0.82
Date: Wed, 22 Nov 2023 23:04:30 +0000
Message-ID: <263550.c1823609505@nixpkgs.nixlore.dev>
In-Reply-To: <263550@nixpkgs.nixlore.dev>
References: <263550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263550#issuecomment-1823609505
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> git bisect says [5b14627](https://github.com/NixOS/nixpkgs/commit/5b146274aef03bfc6b964d8089090d9ae050f47b) `axis2: 1.7.9 -> 1.8.2` broke the `DisnixWebService` build as https://hydra.nixos.org/build/241506548:
> 
> ```
>     [javac] Compiling 7 source files to /build/DisnixWebService-0.10.1/bin
>     [javac] /build/DisnixWebService-0.10.1/src/org/nixos/disnix/client/DisnixInterface.java:70: error: cannot find symbol
>     [javac]             options.setProperty(HTTPConstants.MC_GZIP_REQUEST, Boolean.TRUE);
>     [javac]                                 ^
>     [javac]   symbol:   variable HTTPConstants
>     [javac]   location: class DisnixInterface
> ```

@trofi Hello. Thanks for reporting this issue.

I've submitted an upstream patch to the DisnixWebService project to make it compatible with Axis2 1.8: https://github.com/svanderburg/DisnixWebService/pull/2

In the meantime, I'm going to submit a patch to nixpkgs to avoid breaking the DisnixWebService build for too long.
