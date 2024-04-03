From: "SEIAROTg" <SEIAROTg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] networking.wireguard: generate leaner units
Date: Wed, 03 Apr 2024 22:29:43 +0000
Message-ID: <299339.r1978214737@nixpkgs.nixlore.dev>
In-Reply-To: <299339@nixpkgs.nixlore.dev>
References: <299339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299339#pullrequestreview-1978214737
X-GitHub-Login: SEIAROTg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM.

I feel the original string interpolation is slightly more readable though. Can we do something like this instead?

```nix
script = pipe ''
   # original code
'' [(split "\n+") (filter isString) (concatStringsSep "\n")]
```

Reviewed-by: SEIAROTg <SEIAROTg@users.noreply.github.com>
