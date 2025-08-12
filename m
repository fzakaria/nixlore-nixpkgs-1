From: "ntninja" <ntninja@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: radicale: auth socket connect fails with "Address family not supported by protocol"
Date: Tue, 12 Aug 2025 08:43:17 +0000
Message-ID: <391477.c3178337434@nixpkgs.nixlore.dev>
In-Reply-To: <391477@nixpkgs.nixlore.dev>
References: <391477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/391477#issuecomment-3178337434
X-GitHub-Login: ntninja
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can work around this by doing:

```nix
systemd.services.radicale = {
    serviceConfig = {
        ReadOnlyPaths = lib.mkAfter [ "/run/dovecot" ];
        RestrictAddressFamilies = lib.mkAfter [ "AF_UNIX" ];
    };
};
```

But it be nice if it did that automatically, yes!
