From: "anpin" <anpin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nuget-to-nix: Add support for nuget.config
Date: Fri, 05 Apr 2024 17:46:39 +0000
Message-ID: <296134.c2040327775@nixpkgs.nixlore.dev>
In-Reply-To: <296134@nixpkgs.nixlore.dev>
References: <296134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296134#issuecomment-2040327775
X-GitHub-Login: anpin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are you sure it's actually deterministic?

I don't really think so

> That's hitting an error specific to your changed nuget-to-nix. I'm curious what happens with the existing one.

You are right. I tried overriding my fix with master branch and to my surprise it actually works just fine without it.
```console
nix run -I nixpkgs=flake:github:NixOS/nixpkgs/master  .\#no-config $GH_USERNAME $GH_PAT
```

Now I'm really puzzled as to why it was failing for me in the private project which actually lead me to  implement this PR
