From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] netbird: unbreak `netbird-ui` build
Date: Wed, 19 Mar 2025 09:46:52 +0000
Message-ID: <390989.c2735958264@nixpkgs.nixlore.dev>
In-Reply-To: <390989@nixpkgs.nixlore.dev>
References: <390989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390989#issuecomment-2735958264
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I replaced:

```nix
  versionCheckProgram = "${placeholder "out"}/bin/${finalAttrs.meta.mainProgram}";
```

with

```nix
  versionCheckProgram = "${placeholder "out"}/bin/${if ui then "netbird-ui" else "netbird"}";
```

and it worked. I don't like code duplication, but I don't really understand why it's failing when using `finalAttrs.meta.mainProgram` either.

I suspected it has something to do with https://github.com/NixOS/nixpkgs/pull/390220, perhaps @ShamrockLee may help here.
