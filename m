From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] `lib.fileset.fileFilter`: Predicate attribute for file extension
Date: Mon, 20 Nov 2023 00:21:49 +0000
Message-ID: <266362.c1818032242@nixpkgs.nixlore.dev>
In-Reply-To: <266362@nixpkgs.nixlore.dev>
References: <266362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266362#issuecomment-1818032242
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not bad, here's another idea though:

```nix
lib.fileset.fileFilter (file:
  file.fullExt != "tar.gz"
) ./.
```

and

```nix
lib.fileset.fileFilter (file:
  file.lastExt != "gz"
) ./.
```

I do think there's some benefit to getting the extension value directly, e.g. you could do
```nix
lib.fileset.fileFilter (file:
  if file.ext == null then
    true
  else
    {
      nix = false;
      c = true;
      h = false;
    }.${file.lastExt}
    or (throw "Don't know what to do with file extension ${file.lastExt}")
) ./.
```

Also there wouldn't be a problem to have multiple of these. Their names make them pretty obvious.
