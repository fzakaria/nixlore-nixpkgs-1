From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] netbird: unbreak `netbird-ui` build
Date: Wed, 19 Mar 2025 18:43:49 +0000
Message-ID: <390989.c2737681069@nixpkgs.nixlore.dev>
In-Reply-To: <390989@nixpkgs.nixlore.dev>
References: <390989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390989#issuecomment-2737681069
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I replaced:
> 
> ```nix
>   versionCheckProgram = "${placeholder "out"}/bin/${finalAttrs.meta.mainProgram}";
> ```
> 
> with
> 
> ```nix
>   versionCheckProgram = "${placeholder "out"}/bin/${if ui then "netbird-ui" else "netbird"}";
> ```
> 
> and it worked. I don't like code duplication, but I don't really understand why it's failing when using `finalAttrs.meta.mainProgram` either.
> 
> I suspected it has something to do with #390220, perhaps @ShamrockLee may help here.

Just checked PR #225051 and PR #390220 but didn't find suspicious lines that would cause the changes. That's weird. I'll look again tomorrow.
