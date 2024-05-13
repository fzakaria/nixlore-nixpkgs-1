From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update fontconfig propagatedBuildInputs
Date: Mon, 13 May 2024 10:58:52 +0000
Message-ID: <311273.c2107270891@nixpkgs.nixlore.dev>
In-Reply-To: <311273@nixpkgs.nixlore.dev>
References: <311273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311273#issuecomment-2107270891
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, it is only declared a private dependency so there should be no need to propagate unless linking fontconfig statically (in which case stdenv will propagate all dependencies automatically):

```ShellSession
$ rg expat /nix/store/75faabxazn4q8mq992yvg1xfjla12l3y-fontconfig-2.15.0-dev/lib/pkgconfig/fontconfig.pc
15:Requires.private:  expat
```
