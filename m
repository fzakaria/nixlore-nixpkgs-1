From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] waybar: include the systemd user unit
Date: Sat, 21 Sep 2024 19:54:40 +0000
Message-ID: <340874.c2365302744@nixpkgs.nixlore.dev>
In-Reply-To: <340874@nixpkgs.nixlore.dev>
References: <340874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340874#issuecomment-2365302744
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I think we may need to add an explicit wantedBy actually, since our nix code to generate etc doesn't look at the install section.
> 
> Looks like it does automatically add WantedBy (without any involvement from the module)
> 
> ![image](https://github.com/user-attachments/assets/d3efde29-7193-4edd-940a-dea9232b8fa2)
> 
> But it doesn't hurt to override it anyway
> 

@JohnRTitor yeah but the code that assembles the systemd directory in NixOS doesn't consider a unit's install section, it only takes into consideration the dependencies that are present in the module system options. Systemd also doesn't read this section unless you imperatively enable the service, which no one does on NixOS.
(These dependencies are materialised via symlinks in the systemd directory, which systemd creates based on the install section when you imperatively enable services, and NixOS creates them based on the configuration.)

So if we don't add the dependency explicitly in the module, the service won't be pulled in.
