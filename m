From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] pinact: 1.0.0 -> 1.1.2 and set CGO_ENABLED=0
Date: Wed, 08 Jan 2025 09:56:34 +0000
Message-ID: <368078.c2577258098@nixpkgs.nixlore.dev>
In-Reply-To: <368078@nixpkgs.nixlore.dev>
References: <368078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368078#issuecomment-2577258098
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the `gen-jsonschema` binary shouldn't be part of the output, right? Maybe set [`subPackages = [  "cmd/pinact" ];`](https://nixos.org/manual/nixpkgs/unstable/#var-go-subPackages).

```
❯ l ./results/pinact-x86_64-linux/bin/
Permissions Size User Date Modified Name
.r-xr-xr-x  3.7M root  1 Jan  1970  gen-jsonschema
.r-xr-xr-x   11M root  1 Jan  1970  pinact
```
