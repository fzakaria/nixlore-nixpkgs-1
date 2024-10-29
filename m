From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocsinventory-agent: 2.10.1 -> 2.10.4
Date: Tue, 29 Oct 2024 20:08:28 +0000
Message-ID: <351733.c2445228240@nixpkgs.nixlore.dev>
In-Reply-To: <351733@nixpkgs.nixlore.dev>
References: <351733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351733#issuecomment-2445228240
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like 

```nix
postPatch = ''
  substituteInPlace lib/Ocsinventory/Agent/Config.pm \
    --replace-fail "use Getopt::Long;" "use Getopt::Long qw(:config no_ignore_case);"
'';
```

is a resolution.

`no_ignore_case` configuration flag can be passed to `Getopt::Long`

EDIT: added the `postPatch` in this PR.
