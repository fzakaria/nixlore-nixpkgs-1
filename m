From: "justinlovinger" <justinlovinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: protonvpn-gui: issues connecting to VPN regardless of protocal.
Date: Sat, 19 Jul 2025 22:42:41 +0000
Message-ID: <425431.c3092611457@nixpkgs.nixlore.dev>
In-Reply-To: <425431@nixpkgs.nixlore.dev>
References: <425431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425431#issuecomment-3092611457
X-GitHub-Login: justinlovinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [@npousette](https://github.com/npousette) You are correct. Currently, you can enable the openvpn plugin in networkmanager to fix this issue.
> 
> `networking.networkmanager.plugins = with pkgs; [ networkmanager-openvpn ];`
> 
> That being said, I wonder if there is a method to fix directly when installing the application... I currently have no idea how to do that.

You could add a NixOS module for ProtonVPN that adds `networking.networkmanager.plugins = with pkgs; [ networkmanager-openvpn ];` when enabled. A NixOS module is generally the solution when an application needs more than a single package to work.
