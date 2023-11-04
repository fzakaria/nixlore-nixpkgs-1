From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/mediawiki: fix nginx rewrites and pin php to 8.1
Date: Sat, 04 Nov 2023 19:18:17 +0000
Message-ID: <265506.c1793532310@nixpkgs.nixlore.dev>
In-Reply-To: <265506@nixpkgs.nixlore.dev>
References: <265506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265506#issuecomment-1793532310
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

API now works for me:
```
$ curl  "https://nixos-wiki.thalheim.io/w/rest.php/v1/search/page?q=vim&limit=1"
{"pages":[{"id":17,"key":"Vim","title":"Vim","excerpt":"  environment.systemPackages = with pkgs; [ <span class='searchmatch'>vim</span> ];\n  environment.systemPackages = with pkgs; [ <span class='searchmatch'>vim</span>_configurable ];\n","matched_title":null,"description":null,"thumbnail":null}]}
```
I now have to apply some patches to mediawiki, but I am unsure why this only happens to us (I would expect that other people also should see these errors): https://github.com/Mic92/nixos-wiki-infra/tree/45d4ffe847d5bc39b58d758d4b8cedd32bb49791/modules/nixos-wiki
