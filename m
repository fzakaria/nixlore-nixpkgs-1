From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Home Assistant Custom Component Errata
Date: Sat, 25 Nov 2023 23:22:06 +0000
Message-ID: <269940.c1826440953@nixpkgs.nixlore.dev>
In-Reply-To: <269940@nixpkgs.nixlore.dev>
References: <269940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269940#issuecomment-1826440953
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this kind of naming scheme does not work with `with`. Or at least it makes it unnecessarily hard to use.

```nix
with home-assistant-custom-components; [
  "mweinelt/prometheus_sensor" # is a string
  mweinelt/prometheus_sensor # is a path
  # how to get a package from within the scope, when it contains a slash?
];
```

Back to the drawing board. Maybe "mweinelt-prometheus_sensor", since the domain may not contain dashes anyway (I think). But dashes may be contained in the `owner` name, meh.
