From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/syncthing: add guiPasswordFile option
Date: Fri, 08 Mar 2024 06:31:10 +0000
Message-ID: <290485.c1985113397@nixpkgs.nixlore.dev>
In-Reply-To: <290485@nixpkgs.nixlore.dev>
References: <290485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290485#issuecomment-1985113397
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not a full review, but I think that
>
> > `pw_bcrypt=$(${pkgs.mkpasswd}/bin/mkpasswd -m bcrypt $(<${cfg.guiPasswordFile }))`
>
> will put the clear-text password in process listings. Better do something like `pw_bcrypt=$(${pkgs.mkpasswd}/bin/mkpasswd -m bcrypt --stdin <"${cfg.guiPasswordFile}")`

Maybe the the old version stripped trailing newline from the passord file but the new does not?
