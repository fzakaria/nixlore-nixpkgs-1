From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fastchess: init at 1.4.0-alpha
Date: Fri, 20 Jun 2025 07:45:05 +0000
Message-ID: <418338.c2990152908@nixpkgs.nixlore.dev>
In-Reply-To: <418338@nixpkgs.nixlore.dev>
References: <418338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418338#issuecomment-2990152908
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think is better to do this :

What is

```
  postPatch = ''
    substituteInPlace app/Makefile \
      --replace "-march=native" "-march=x86-64"
  '';
```

`-march=native` will be ignored by cc wrapper, so it's fine not to replace it. But how does `-march=x86-64` make sense on other architectures?
