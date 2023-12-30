From: "camillemndn" <camillemndn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefoxpwa: init at 2.11.1
Date: Sat, 30 Dec 2023 17:22:29 +0000
Message-ID: <263404.c1872569084@nixpkgs.nixlore.dev>
In-Reply-To: <263404@nixpkgs.nixlore.dev>
References: <263404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263404#issuecomment-1872569084
X-GitHub-Login: camillemndn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hey, didn't realize this was here so I'm gonna just copy-paste what I wrote in [here](https://github.com/filips123/PWAsForFirefox/issues/204)
> 
> 
> 
> https://github.com/Rutherther/nur-pkgs/tree/master/pkgs/firefoxpwa found it packaged by someone in NUR, but outdated (2.7.3, current 2.9.1), would it be possible to get it working based on this? I managed to get it installed and was able to get through connector recognition phase and even runtime installation, but wasn't able to actually run a PWA that I successfully installed according to the extension, just wasn't starting up (microsoft teams in my case), but I'm not sure if it's because it's outdated or because something else there is broken
> 
> 
> 
> Here's minimal working config (using HM, but should work without, I just modified my own config a bit, stripping out unneeded stuff):
> 
> ```nix
> 
> home.packages = with pkgs; [
> 
> 	nur.repos.rutherther.firefoxpwa
> 
> ];
> 
> programs.firefox = {
> 
> 	enable = true;
> 
>     package = pkgs.firefox.override {
> 
>       	nativeMessagingHosts = with pkgs; [
> 
>         	nur.repos.rutherther.firefoxpwa-unwrapped
> 
> 		];
> 
> 	};
> 
> };
> 
> ```
> 
> 
> 
> I really like firefox (or floorp, override also works there btw, started using it recently, cuz after using Vivaldi, can't live without sidebar, but I really prefer firefox with it's performance and degree of additional customizability I can get with extensions) and the only thing that keeps me from using it 100% of the time is the lack of PWA support, which this extension could remedy.
> 
> 
> 
> EDIT: PWA launches only if run through CLI, but not browser UI, although I'm getting this:
> 
> ```
> 
> [GFX1-]: glxtest: libpci missing
> 
> [GFX1-]: vaapitest: ERROR
> 
> [GFX1-]: vaapitest: VA-API test failed: libva-drm.so.2 is missing.
> 
> ```
> 
> But I'm assuming it's not as big of a deal since it still worked?

Hi, did you actually try this PR? It has been perfectly functional as is for months now on my machines. I would really like to see it merged.
