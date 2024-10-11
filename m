From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinygo: 0.32.0 -> 0.33.0
Date: Fri, 11 Oct 2024 17:19:14 +0000
Message-ID: <341170.c2407831773@nixpkgs.nixlore.dev>
In-Reply-To: <341170@nixpkgs.nixlore.dev>
References: <341170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341170#issuecomment-2407831773
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello @dyegoaurelio , I could reproduce your issue. But the issue is not the removal of directories from the source. The issue was, that earlier the `buildGoModule` defaulted to go version 1.22. This has since been changed to default to 1.23 here:

* #342429 

That PR has not landed in master yet, but once it does, please check again, it should work then with go 1.23. You can consult the nix repl to check the state:

```
$ nix repl --file https://github.com/NixOS/nixpkgs/archive/staging.tar.gz
nix-repl> buildGoModule == buildGo122Module
false
nix-repl> buildGoModule == buildGo123Module
true
```
