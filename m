From: "markus1189" <markus1189@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hplipWIthPlugin: curl for hplip-3.24.4-plugin.run returns error 403
Date: Sun, 23 Mar 2025 09:44:33 +0000
Message-ID: <391727.c2746117508@nixpkgs.nixlore.dev>
In-Reply-To: <391727@nixpkgs.nixlore.dev>
References: <391727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/391727#issuecomment-2746117508
X-GitHub-Login: markus1189
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also used the ad-hoc solution via nix-repl:

```nix
pkgs.fetchurl {
  url = "https://developers.hp.com/sites/default/files/hplip-3.24.4-plugin.run";
  hash = "sha256-Hzxr3SVmGoouGBU2VdbwbwKMHZwwjWnI7P13Z6LQxao=";
  curlOptsList = [
    "-A"
    "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/92.0.4515.159 Safari/537.36"
  ];
}
```
