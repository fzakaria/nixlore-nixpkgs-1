From: "fsnkty" <fsnkty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qbittorrent: init
Date: Thu, 03 Oct 2024 05:51:49 +0000
Message-ID: <287923.c2390579622@nixpkgs.nixlore.dev>
In-Reply-To: <287923@nixpkgs.nixlore.dev>
References: <287923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287923#issuecomment-2390579622
X-GitHub-Login: fsnkty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > unable to replicate please link to the code that encountered this.
> 
> This is my configuration which gives that warning: https://gist.github.com/poperigby/8e669dd14165320a81d714b673e84eae
> 
> > isn't not giving the option a default null already? it is nullOr port
> 
> I don't think so, because not specifying `torrentingPort` makes it fail to evaluate saying that it's `used but not defined`, meaning there's no default value.

Yeah you need to use the package from this PR. e.g.. setting `config.services.qbittorrent.package = inputs.qbit.legacyPackages.${pkgs.system}.qbittorrent-nox`
