From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustdesk-server: init module
Date: Wed, 06 Dec 2023 20:08:13 +0000
Message-ID: <272501.c1843612649@nixpkgs.nixlore.dev>
In-Reply-To: <272501@nixpkgs.nixlore.dev>
References: <272501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272501#issuecomment-1843612649
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The CI says "error: attribute 'rustdesk-server' missing" although rustdesk-server is in unstable channel 🤔

```
error: builder for '/nix/store/mn9kqzh7b0ff21f8y50yij0c8njaniiv-lazy-options.json.drv' failed with exit code 1;
       last 10 log lines:
       >
       >             8|       description = "The directus package to use";
       >             9|       default = pkgs.rustdesk-server;
       >              |                 ^
       >            10|     };
       > Cacheable portion of option doc build failed.
       > Usually this means that an option attribute that ends up in documentation (eg `default` or `description`) depends on the restricted module arguments `config` or `pkgs`.
```

I believe this is due to the lack of a `defaultText` for the package option. Things like `description`s, defaults, and other attributes that is used to build the manual should not depend on `pkgs`, as mentioned in the last error message.

The easiest way to avoid it is to just swap the whole option out for `mkPackageOption`.
