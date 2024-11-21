From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.05] amazon-ssm-agent: 3.3.859.0 -> 3.3.987.0
Date: Thu, 21 Nov 2024 15:01:10 +0000
Message-ID: <352949.c2491466736@nixpkgs.nixlore.dev>
In-Reply-To: <352949@nixpkgs.nixlore.dev>
References: <352949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352949#issuecomment-2491466736
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~I don't see the package being overridden anywhere, how could it be different?~~

Edit: it is overridden in `nixos/modules/services/misc/amazon-ssm-agent.nix`:
```
35:      default = pkgs.amazon-ssm-agent.override { overrideEtc = false; };
```
So a flaky test.
