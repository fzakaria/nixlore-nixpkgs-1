From: "terlar" <terlar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libirecovery: fix udevrule
Date: Mon, 23 Jun 2025 15:11:54 +0000
Message-ID: <419291.c2996874613@nixpkgs.nixlore.dev>
In-Reply-To: <419291@nixpkgs.nixlore.dev>
References: <419291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419291#issuecomment-2996874613
X-GitHub-Login: terlar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems one option is to use the `configureFlagsArray`:

```nix
  preConfigure = ''
    configureFlagsArray+=(
      "--with-udevrule=OWNER=\"root\", GROUP=\"myusergroup\", MODE=\"0660\""
    )
  '';
```
