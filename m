From: "sokai" <sokai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] caddy: add suport for compiling Caddy with plugins
Date: Wed, 03 Sep 2025 20:23:15 +0000
Message-ID: <358586.c3250659481@nixpkgs.nixlore.dev>
In-Reply-To: <358586@nixpkgs.nixlore.dev>
References: <358586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358586#issuecomment-3250659481
X-GitHub-Login: sokai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@stepbrobd  Thanks for your fast reply! :)

> using `overrideAttrs` to inject `GOPROXY` into the build env var

Yes, think so …

**Current/simple setup**
```
caddyWithPlugins = pkgs.caddy.withPlugins {
  plugins = [
    […]
  ];
  hash = "sha256-9TR2vFgrxupy8O4i+a05+/Fj2D4sQCw42q2odX22fD0=";
};

```

**`overrideAttrs` setup**
```
caddyWithPlugins = (pkgs.caddy.overrideAttrs (
  finalAttrs: prevAttrs: {
    env.GOPROXY = "http://$MYATHENSPROXYHOSTNAME:3000,https://proxy.golang.org,direct";
  }
)).withPlugins {
  plugins = [
    […]
  ];
  hash = "sha256-9TR2vFgrxupy8O4i+a05+/Fj2D4sQCw42q2odX22fD0=";
};
```

With both setups `$GOPROXY` isn't used … :/
