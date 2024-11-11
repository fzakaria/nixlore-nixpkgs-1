From: "spacekitteh" <spacekitteh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: nginx module `nginx-otel`
Date: Mon, 11 Nov 2024 03:27:16 +0000
Message-ID: <355118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355118
X-GitHub-Login: spacekitteh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**
Adds opentelemetry capabilities to nginx. I have tried packaging it myself, but I can't figure out how to get it to use the nginx sources.

```nix
  otel = {
    name = "otel";
    inputs = with pkgs; [cmake];
    src = pkgs.fetchFromGitHub {
      name = "otel";
      owner = "nginxinc";
      repo = "nginx-otel";

      #2024-11-11
      rev = "1074d02758156a8c2e5a9e32f16293353226e830";
      hash = "sha256-HZc+nizyHFFal7WM3DKdCJ/HD/inh22/WPEHro/vzcI=";
    };
    meta = with lib; {
      description = "NGINX OpenTelemetry instrumentation module";
      homepage = "https://github.com/nginxinc/nginx-otel";
      license = with licenses; [asl20];
      maintainers = [];
    };
  };
```

**Metadata**

* homepage URL: https://github.com/nginxinc/nginx-otel
* source URL: https://github.com/nginxinc/nginx-otel
* license: asl20
* platforms: linux

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/355118
