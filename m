From: "HannesGitH" <HannesGitH@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vdhcoapp: manual bootstrap required for browser integrations
Date: Mon, 17 Mar 2025 10:33:24 +0000
Message-ID: <383755.c2729001193@nixpkgs.nixlore.dev>
In-Reply-To: <383755@nixpkgs.nixlore.dev>
References: <383755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/383755#issuecomment-2729001193
X-GitHub-Login: HannesGitH
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

unfortunately this is expected behavior, as vdhcoapp does some configuration that would be hard/unnecessary to reproduce with the nix derivation.
I mean it would indeed be nice if it worked ootb, but I dont have time to port all the vdhcoapp runtime setup to nix.

But, you can still add the configuration to your browser (firefox (or any of its forks)) by doing:
```nix
    programs.firefox.nativeMessagingHosts = [ pkgs.vdhcoapp ];
```
which allows you to skip the manual setup invocation for this specific browser
