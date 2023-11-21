From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python311Packages.torch: choose magma at the expression level
Date: Tue, 21 Nov 2023 13:34:04 +0000
Message-ID: <268746.c1820936935@nixpkgs.nixlore.dev>
In-Reply-To: <268746@nixpkgs.nixlore.dev>
References: <268746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268746#issuecomment-1820936935
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `magma-cuda`

I checked the build with fewer capabilities, it's fine:

```bash
❯ nix build -f './.' --arg config '{ cudaCapabilities = [ "8.6" ]; enableForwardCompat = false; allowUnfree = true; }' -L magma-cuda --print-out-paths
/nix/store/gyyxjscy74gz535i629sfwv9pzzv1q45-magma-2.7.2
```

The default fat builds are... taking a while
