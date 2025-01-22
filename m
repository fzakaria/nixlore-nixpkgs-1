From: "jarjee" <jarjee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jetbrains.gateway: Can no longer start client
Date: Wed, 22 Jan 2025 23:55:10 +0000
Message-ID: <375254.c2608509981@nixpkgs.nixlore.dev>
In-Reply-To: <375254@nixpkgs.nixlore.dev>
References: <375254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/375254#issuecomment-2608509981
X-GitHub-Login: jarjee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I've managed to use bwrap to fix this, you need this flake overlay:
```
  jetbrains = prev.jetbrains // {
    gateway = let
      unwrapped = prev.jetbrains.gateway;
    in prev.buildFHSEnv {
      name = "gateway";
      inherit (unwrapped) version;

      runScript = prev.writeScript "gateway-wrapper" ''
        unset JETBRAINS_CLIENT_JDK
        exec ${unwrapped}/bin/gateway "$@"
      '';

      meta = unwrapped.meta;

      passthru = {
        inherit unwrapped;
      };
    };
  };
```

I had used home-manager to manage my ssh config, the symlink breaks bwrap for reasons that aren't clear to me (home-manager symlinks the ssh config from the nix store). Removing the symlink & the prepackaged jdk (relying on the jdk that's included with the local client) works fine.
