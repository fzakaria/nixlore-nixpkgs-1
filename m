From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox NixExtensions no longer works after upgrading to 23.11
Date: Tue, 28 Oct 2025 00:20:31 +0000
Message-ID: <273509.c3453908066@nixpkgs.nixlore.dev>
In-Reply-To: <273509@nixpkgs.nixlore.dev>
References: <273509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273509#issuecomment-3453908066
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently the wrapper supports extension installation via policy.

Current situation with policy installation, trying to install one uBlockOrigin and a personal unsigned addon: 
* `firefox` fails both checks, but if I override the check it installs uBlockOrigin just fine (and fails to install the unsigned extension)
* `firefox-esr` fails both checks, but if I override the check (and set `xpinstall.signatures.required` to false in about:config part) both extensions are installed 
* `firefox-devedition` claims to allow unsigned extensions but not sideloading, but if the check is overriden and the about:config option set, both extensions are installed
* `librewolf` passes both checks and extension installation works.

The observed behaviour actually matches my best effort to understand upstream documentation. 

In general, this check mistakenly blocks the part of the functionality that works _everywhere_, and also blocks the functionality on browsers where _everything_ works fine.

@Infinidoge is the sideloading capability check completely obsoleted by the enterprise policy approach used now?
