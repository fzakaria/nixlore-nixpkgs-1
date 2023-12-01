From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages: update
Date: Fri, 01 Dec 2023 15:32:57 +0000
Message-ID: <271429.c1836314491@nixpkgs.nixlore.dev>
In-Reply-To: <271429@nixpkgs.nixlore.dev>
References: <271429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271429#issuecomment-1836314491
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How can I keep these patches when running update?
```
      (sources."workerd-1.20231030.0" // {
        dependencies = [
          sources."@cloudflare/workerd-linux-64-1.20231030.0"
        ];
      })
```

```
    "@cloudflare/workerd-linux-64-1.20231030.0" = {
      name = "_at_cloudflare_slash_workerd-linux-64";
      packageName = "@cloudflare/workerd-linux-64";
      version = "1.20231030.0";
      src = fetchurl {
        url = "https://registry.npmjs.org/@cloudflare/workerd-linux-64/-/workerd-linux-64-1.20231030.0.tgz";
        sha512 = "2HUeRTvoCC17fxE0qdBeR7J9dO8j4A8ZbdcvY8pZxdk+zERU6+N03RTbk/dQMU488PwiDvcC3zZqS4gwLfVT8g==";
      };
    };
```
The "proper" solution would be to include optional dependencies for `workerd`
