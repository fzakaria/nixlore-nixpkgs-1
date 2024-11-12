From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] taterclient-ddnet: 8.6.0 -> 8.6.1
Date: Tue, 12 Nov 2024 23:11:18 +0000
Message-ID: <355034.c2471807635@nixpkgs.nixlore.dev>
In-Reply-To: <355034@nixpkgs.nixlore.dev>
References: <355034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355034#issuecomment-2471807635
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see this is just a bump, but there's a x86 darwin failure from wrong SDK version. Could you replace the darwin build inputs with `apple-sdk_11` to fix that.

```nix
++ lib.optionals stdenv.hostPlatform.isDarwin (
      with darwin.apple_sdk.frameworks;
      [
        Carbon
        Cocoa
        OpenGL
        Security
      ]
    );
```
to

```nix
++ lib.optionals stdenv.hostPlatform.isDarwin [
        apple-sdk_11
      ];
