From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appvm: unstable-2021-12-20 -> 0.6
Date: Mon, 21 Apr 2025 17:48:18 +0000
Message-ID: <400576.c2819117659@nixpkgs.nixlore.dev>
In-Reply-To: <400576@nixpkgs.nixlore.dev>
References: <400576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400576#issuecomment-2819117659
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The vendorHash doesn't need an update?

Remove `with lib;` from meta:
```
  meta = {
    description = "Nix-based app VMs";
    homepage = "https://code.dumpstack.io/tools/${pname}";
    maintainers = with lib.maintainers; [
      dump_stack
      cab404
      onny
    ];
    license = lib.licenses.gpl3;
  };
```

otherwise LGTM :)
