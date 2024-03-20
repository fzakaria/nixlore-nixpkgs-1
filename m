From: "sobornostea" <sobornostea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libreoffice-qt doesn't start
Date: Wed, 20 Mar 2024 13:37:00 +0000
Message-ID: <291571.c2009585556@nixpkgs.nixlore.dev>
In-Reply-To: <291571@nixpkgs.nixlore.dev>
References: <291571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/291571#issuecomment-2009585556
X-GitHub-Login: sobornostea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the curious, I found the source of the bug, it's unrelated to nix but for posterity

In my configuration, I have the following option set as a shortcut 
```nix 
home.sessionVariables.RR = "$HOME/Repositories";
```

This interferes with this code in the [libreoffice script](https://github.com/LibreOffice/core/blob/cc60e2eacdf2d55e0f52754d1e0801479b199615/desktop/scripts/soffice.sh#L75) :

```sh
# force the --record option if the RR variable is set
test -n "$RR" && EXTRAOPT="--record"
```
