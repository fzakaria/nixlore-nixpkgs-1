From: "danc86" <danc86@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "stack smashing detected" since recent 23.05 upstream change when entering nix-shell with buildFHSUserEnv
Date: Sun, 12 Nov 2023 22:51:54 +0000
Message-ID: <262080.c1807268932@nixpkgs.nixlore.dev>
In-Reply-To: <262080@nixpkgs.nixlore.dev>
References: <262080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/262080#issuecomment-1807268932
X-GitHub-Login: danc86
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had been doing this as a workaround:

```
  profile = ''
    unset LD_LIBRARY_PATH
  '';
```

With latest `nixos-23.05` branch my workaround isn't needed. Looks like https://github.com/NixOS/nixpkgs/pull/263378 has fixed this.
