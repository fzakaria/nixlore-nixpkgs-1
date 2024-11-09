From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.types: attrsWith named placeholder
Date: Sat, 09 Nov 2024 15:40:41 +0000
Message-ID: <344216.c2466261708@nixpkgs.nixlore.dev>
In-Reply-To: <344216@nixpkgs.nixlore.dev>
References: <344216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344216#issuecomment-2466261708
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 @infinisil I just found why omitting `functor.wrapped` breaks the manual:
 
  https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/mail/public-inbox.nix#L10
  
  Seems like this line was added in https://github.com/NixOS/nixpkgs/pull/104457
  And unfortunately depends on the internal structure of the attrsOf type. 
  
  I made this PR to fix the problem:
  https://github.com/NixOS/nixpkgs/pull/354800
