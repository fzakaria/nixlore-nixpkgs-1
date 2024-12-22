From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] carburetor: init at 5.0.0
Date: Sun, 22 Dec 2024 16:25:51 +0000
Message-ID: <309642.c2558509698@nixpkgs.nixlore.dev>
In-Reply-To: <309642@nixpkgs.nixlore.dev>
References: <309642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309642#issuecomment-2558509698
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should avoid patching as much as possible, much better would be

```nix
{
  lib,
  ...,
  withObfuscated ? true,
  withSnowflake ? true,
}:
{
  ...
  propagatedBuildInputs =
    [ ]
    ++ lib.optional withObfuscated obfuscated
    ++ lib.optional withSnowflake snowflake;
  ...
}
```

Oh, this doesn't work, never mind
https://framagit.org/tractor/carburetor/-/blob/main/src/actions.py?ref_type=heads#L304
