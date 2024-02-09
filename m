From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tor: disabled tests on aarch32
Date: Fri, 09 Feb 2024 14:30:50 +0000
Message-ID: <286792.c1936036947@nixpkgs.nixlore.dev>
In-Reply-To: <286792@nixpkgs.nixlore.dev>
References: <286792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286792#issuecomment-1936036947
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you recheck the darwin/aarch64 build without `doCheck` disabled?

I just tried it and darwin/aarch64 issues are gone. You can remove the related comment and use only:

```
doCheck = !(stdenv.isLinux && stdenv.isAarch32);
```

There is another issue (dependency torsocks being broken on darwin), but I will address that in another PR.
