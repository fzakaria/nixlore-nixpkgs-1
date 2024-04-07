From: "stv0g" <stv0g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tpm2-openssl: init at 1.2.0
Date: Sun, 07 Apr 2024 10:30:44 +0000
Message-ID: <299626.c2041411704@nixpkgs.nixlore.dev>
In-Reply-To: <299626@nixpkgs.nixlore.dev>
References: <299626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299626#issuecomment-2041411704
X-GitHub-Login: stv0g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I found the issue. It was broken by this recommendation by @SuperSandro2000 
 https://github.com/NixOS/nixpkgs/pull/299626#discussion_r1550152005.

Environment variables are not substituted in `configureFlags`. Or only if properly escaped:

```diff
---  configureFlags = [ "--with-modulesdir=$out/lib/ossl-modules" ];
+++  configureFlags = [ "--with-modulesdir=$$out/lib/ossl-modules" ];
```

I've seen that this is handled quite inconsistently in Nixpkgs. Some packages are using the escaping with `$$`, others are extending `configureFlags` in the `preConfigure` hook.

I will draft another PR to align this tree-wide.
