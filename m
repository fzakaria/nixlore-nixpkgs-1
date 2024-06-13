From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pnpm: 9.1.1 -> 9.3.0
Date: Thu, 13 Jun 2024 07:17:04 +0000
Message-ID: <319042.c2164778879@nixpkgs.nixlore.dev>
In-Reply-To: <319042@nixpkgs.nixlore.dev>
References: <319042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319042#issuecomment-2164778879
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `surrealist` build fails on Hydra as well:

https://hydra.nixos.org/build/263034298

And the log there is missing, because `surrealist.embed` is failing to build - @MDM23 see build log here:

https://gist.github.com/doronbehar/b165a5912be8bd06b9857a9b35eede8d

I'm not sure why. Besides that, I ran:

```
nix build --rebuild -Lf. --keep-going \
  pgrok.pnpmDeps \
  renovate.pnpmDeps \
  youtube-music.pnpmDeps \
  surrealist.ui.pnpmDeps
```

And they all succeeded, hence this version bump looks totally good to me.
