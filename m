From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] carburetor: init at 5.0.0
Date: Thu, 30 Jan 2025 11:13:13 +0000
Message-ID: <309642.c2624199378@nixpkgs.nixlore.dev>
In-Reply-To: <309642@nixpkgs.nixlore.dev>
References: <309642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309642#issuecomment-2624199378
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hi. I don't know how to use the `with` options in the `postInstall` script.

Just ask

```nix
postInstall = ''
  echo 123
''
++ lib.optionalString withSomething ''
  echo I exist only when "something" is enabled!
'';
```
