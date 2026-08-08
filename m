From: "DDoSolitary" <DDoSolitary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitlab-runner: let script options accept scripts as strings
Date: Sat, 08 Aug 2026 16:39:10 +0000
Message-ID: <344644.c5227043127@nixpkgs.nixlore.dev>
In-Reply-To: <344644@nixpkgs.nixlore.dev>
References: <344644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344644#issuecomment-5227043127
X-GitHub-Login: DDoSolitary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this doesn't work with scripts with multiple lines e.g.

```nix
services.gitlab-runner.services.foo.preBuildScript = ''
  command1
  command2
'';
```

maybe the config valule should be wrapped with escapeShellArg
