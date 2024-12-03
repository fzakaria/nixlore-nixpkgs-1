From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepin: do not install infrequently used apps by default
Date: Tue, 03 Dec 2024 12:26:52 +0000
Message-ID: <361425.c2514426945@nixpkgs.nixlore.dev>
In-Reply-To: <361425@nixpkgs.nixlore.dev>
References: <361425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361425#issuecomment-2514426945
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> https://github.com/NixOS/nixpkgs/blob/ac35b104800bff9028425fec3b6e8a41de2bbfff/nixos/modules/services/x11/desktop-managers/deepin.nix#L137-L140
> 
> I'm not sure of these, if removed, will any components be broken? Adding library to top-level closure doesn't feel like a good solution (and they are already included in dependencies of other apps?)


They are the basic dependencies of deepin application and are needed anyway. Removing them from here will only affect whether or not they are symlinked to the system path

dtkcommon/qt5platform-plugins/ qt5integration provides dsg configuration and deepin style qt platform plugins, they must be in `environment.systemPackages`.  The dtk development library (dtkcore..dtkdeclarative) may not be necessary
