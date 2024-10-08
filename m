From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nncp: refactor configuration merging
Date: Tue, 08 Oct 2024 12:34:18 +0000
Message-ID: <347262.c2399722946@nixpkgs.nixlore.dev>
In-Reply-To: <347262@nixpkgs.nixlore.dev>
References: <347262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347262#issuecomment-2399722946
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You could make use of `systemd.services.<name>.path` to make the script itself a bit shorter, but this is just a stylistic preference.

https://search.nixos.org/options?channel=unstable&show=systemd.services.%3Cname%3E.path

Further, to remove the need for temporary files, you could utilize the implicit stdout of the for loop to merge everything in one go:
```
for file in *.hjson ; do hjson-cli -j "$file" ; done| jq --slurp add
```
This is untested.
