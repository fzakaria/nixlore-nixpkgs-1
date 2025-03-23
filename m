From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/bat: settings keys only accept string values, despite the format accepting bools and numbers as well
Date: Sun, 23 Mar 2025 11:30:32 +0000
Message-ID: <392323.c2746160049@nixpkgs.nixlore.dev>
In-Reply-To: <392323@nixpkgs.nixlore.dev>
References: <392323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/392323#issuecomment-2746160049
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe add an extra condition, like
```nix
if (isList value)
then map (str: "\"${str}\"") value
else if (isString value)
then "\"${toString value}\""
else "\"${value}\""
```
?
