From: "theobori" <theobori@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quake-injector: init at 06
Date: Sat, 23 Nov 2024 22:45:40 +0000
Message-ID: <358031.c2495677590@nixpkgs.nixlore.dev>
In-Reply-To: <358031@nixpkgs.nixlore.dev>
References: <358031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358031#issuecomment-2495677590
X-GitHub-Login: theobori
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Working great. Thanks for packaging this!
> 
> Only 'quirk' I see is Quake Injector will follow the symlink for the quake executable, for instance `/etc/profiles/per-user/keenan/bin/ironwail` becomes `../../../../../nix/store/nrhlaf3lyp4qwnhmi545a3zpyaqkgm1p-ironwail-0.8.0/bin/ironwail`. Not sure if there's anything you can do for the package here, but this will be a problem when these packages update and you have to change the engine executable.

Unfortunately yes I know, I had the same problem when I wanted to use the binary in my profile under `/etc`.

I tried to edit the `EngineExecutable` value in the `config.properties` file directly, but the application will overwrite it in any case. I don't think there's much I can do about it, it's the upstream's "desired behavior".

In fact, there's already an open issue on the upstream github repository https://github.com/hrehfeld/QuakeInjector/issues/100.
