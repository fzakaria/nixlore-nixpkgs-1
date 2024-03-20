From: "pillowtrucker" <pillowtrucker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: firefox (-devedition) with ca-derivations and contentAddressedByDefault
Date: Wed, 20 Mar 2024 14:25:32 +0000
Message-ID: <297423.c2009701168@nixpkgs.nixlore.dev>
In-Reply-To: <297423@nixpkgs.nixlore.dev>
References: <297423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/297423#issuecomment-2009701168
X-GitHub-Login: pillowtrucker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think my fix worked https://github.com/NixOS/nixpkgs/pull/297466
```zsh
 wrath@JustinMohnsIPod  ~ 
 ❯ ls -lFh /run/current-system/sw/bin/firefox                                                                                                                                     [15:21:10]
lrwxrwxrwx 1 root root 71 Jan  1  1970 /run/current-system/sw/bin/firefox -> /nix/store/ik2jqns8hdds948zbbdj3mbyh3vdnq38-firefox-124.0b9/bin/firefox*

 wrath@JustinMohnsIPod  ~ 
 ❯ sudo -i                                                                                                                                                                        [15:21:17]
root@JustinMohnsIPod:~/ > nix path-info --sigs /nix/store/ik2jqns8hdds948zbbdj3mbyh3vdnq38-firefox-124.0b9
/nix/store/ik2jqns8hdds948zbbdj3mbyh3vdnq38-firefox-124.0b9     ultimate ca:fixed:r:sha256:1zfqifssi8pdhja4rrn1snccpjsyzwkz787si426y617fffld34j
```
