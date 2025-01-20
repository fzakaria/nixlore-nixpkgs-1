From: "CrazyWolf13" <CrazyWolf13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Modrinth doesn't launch on unstable channel
Date: Mon, 20 Jan 2025 17:27:54 +0000
Message-ID: <359820.c2602953171@nixpkgs.nixlore.dev>
In-Reply-To: <359820@nixpkgs.nixlore.dev>
References: <359820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/359820#issuecomment-2602953171
X-GitHub-Login: CrazyWolf13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you soooo much!
This snippet worked for me:
```
	environment.systemPackages =  
	with pkgs; [
		(modrinth-app.overrideAttrs (oldAttrs: {
			buildCommand = 
				''
					gappsWrapperArgs+=(
						--set GDK_BACKEND x11
						--set WEBKIT_DISABLE_DMABUF_RENDERER 1
					)
				''
				+ oldAttrs.buildCommand;
		}))

	];
```
