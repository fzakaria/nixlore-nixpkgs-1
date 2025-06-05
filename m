From: "dasj19" <dasj19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [24.11] rspamd: 3.10.2 -> 3.11.1
Date: Thu, 05 Jun 2025 19:47:29 +0000
Message-ID: <395187.c2945914933@nixpkgs.nixlore.dev>
In-Reply-To: <395187@nixpkgs.nixlore.dev>
References: <395187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395187#issuecomment-2945914933
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I encountered the same issue,
and I am trying to find a more permanent solution, until then I'll use:
```
nixpkgs.config = {
    packageOverrides = pkgs: {
     rspamd = pkgs.rspamd.overrideAttrs (oldAttrs: {
        buildInputs = builtins.filter (pkg: pkg != pkgs.vectorscan) oldAttrs.buildInputs ++ [ pkgs.hyperscan ];
      });
    };
  };
```
