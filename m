From: "scvalex" <scvalex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: livebook: doesn't work as a service
Date: Thu, 25 Jul 2024 11:40:51 +0000
Message-ID: <329869.c2250123293@nixpkgs.nixlore.dev>
In-Reply-To: <329869@nixpkgs.nixlore.dev>
References: <329869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/329869#issuecomment-2250123293
X-GitHub-Login: scvalex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've seen this before and I think it was because livebook was trying to generate a `LIVEBOOK_COOKIE` in some weird way.

This is my current configuration which works:

```
      services.livebook = {
        enableUserService = true;
        package = pkgs.livebook;
        environmentFile = "/home/scvalex/repo/infra/secrets/passwords/livebook";
        extraPackages = with pkgs; [ gnumake gcc git ];
      };
```

```
LIVEBOOK_PASSWORD = "a long string which is my password"
LIVEBOOK_NODE = "livebook"
LIVEBOOK_PORT = 30123
LIVEBOOK_IFRAME_PORT = 30124
LIVEBOOK_COOKIE = "livebook"
```

@q60 Could you try manually setting a `LIVEBOOK_COOKIE` in your service setup, please?
