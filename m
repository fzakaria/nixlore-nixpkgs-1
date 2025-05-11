From: "c2fc2f" <c2fc2f@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Make ``HAProxy`` configuration more Nix-friendly using structured options instead of raw strings
Date: Sun, 11 May 2025 17:05:06 +0000
Message-ID: <406223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/406223
X-GitHub-Login: c2fc2f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

Currently, the HAProxy module in `nixpkgs` relies on passing a raw string to the `config` option, like this:

```nix
services.haproxy.config = ''
  global
    maxconn 1000

  defaults
    log global
    option dontlognull
    option redispatch

  ...
'';
```

This approach, while functional, lacks type safety and composability, and it goes against the declarative and structured nature of Nix.

Would it be possible to support a more Nix-native way of writing HAProxy configurations, such as:

```nix
services.haproxy.config = {
  global = {
    maxconn = 1000;
  };
  defaults = {
    log = "global";
    option = [
      "dontlognull"
      "redispatch"
    ];
  };
  frontend = {
    myfrontend = {
      name = "frontend_test";
      bind = {
        address = "*";
        port = 80;
      };
      mode = "http";
    };
  };
  # Similarly for backend, listen, etc.
};
```

This would greatly improve the developer experience by making configurations easier to validate, override, and compose.

Is there any plan or openness to move in this direction? I’d be happy to contribute or help design the structure if there's interest.

Thanks!

@vifino

---
GitHub: https://github.com/NixOS/nixpkgs/issues/406223
