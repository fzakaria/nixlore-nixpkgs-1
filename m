From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] got: add openssh as input and fix path to the ssh(1) executable
Date: Wed, 20 Mar 2024 09:27:30 +0000
Message-ID: <297154.c2009112810@nixpkgs.nixlore.dev>
In-Reply-To: <297154@nixpkgs.nixlore.dev>
References: <297154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297154#issuecomment-2009112810
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting approach, @wahjava. I'd like to recommend that any such patches would also be proposed upstream.

If we wanted more flexibility with the actual ssh package being used I'd like to suggest a custom input on the got package that can be overridden, e.g.:

`pkgs/applications/version-management/got/default.nix`:
```
{
# …
, ssh
# …
}: 
```


`pkgs/applications/version-management/got/default.nix`
```
got = darwin.apple_sdk_11_0.callPackage ../applications/version-management/got {
  ssh = openssh;
};
```
