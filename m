From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kanidm: rename options to match upstream nomenclature
Date: Tue, 24 Dec 2024 23:17:22 +0000
Message-ID: <359870.c2561486275@nixpkgs.nixlore.dev>
In-Reply-To: <359870@nixpkgs.nixlore.dev>
References: <359870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359870#issuecomment-2561486275
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree that the current names are not the best, I also got slightly confused while upgrading.
However, it seems like kanidm uses different names in different places. So, there’s no canonical spelling that we can adopt.
E.g. if I run `kanidm system oauth2 list`, I get the names we currently use:
```haskell
$ kanidm system oauth2 list
class: account
class: memberof
class: oauth2_resource_server
class: oauth2_resource_server_basic
class: object
displayname: App
name: oauth-app-name
oauth2_rs_origin: …
oauth2_rs_origin_landing: …
…
```

Changing the name used in NixOS has a cost as it’s a breaking change.
As long as the names used in NixOS are also used in kanidm, I think we don’t need to change them (as we’d basically just switch the place in kanidm that is consistent/inconsistent with our names).
