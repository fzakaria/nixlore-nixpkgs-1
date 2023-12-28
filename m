From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: github-runner: can't persistently store runner files
Date: Thu, 28 Dec 2023 17:52:53 +0000
Message-ID: <277188.c1871379431@nixpkgs.nixlore.dev>
In-Reply-To: <277188@nixpkgs.nixlore.dev>
References: <277188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/277188#issuecomment-1871379431
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can control the sandboxing using [service overrides](https://search.nixos.org/options?channel=23.05&show=services.github-runners.%3Cname%3E.serviceOverrides&from=0&size=50&sort=relevance&type=packages&query=serviceOverrides). For example:

```nix
services.github-runner.serviceOverrides = {
  ReadWritePaths = [
    "/some/path"
  ];
};
```
