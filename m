From: "fortydeux" <fortydeux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE: Multiple issues on latest unstable
Date: Wed, 12 Feb 2025 22:20:00 +0000
Message-ID: <380479.c2654967267@nixpkgs.nixlore.dev>
In-Reply-To: <380479@nixpkgs.nixlore.dev>
References: <380479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380479#issuecomment-2654967267
X-GitHub-Login: fortydeux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I experienced a similar issue after doing a system & home-manager flake update: No Panels/Widgets loading in Plasma, and errors when trying to add panels/widgets. 

I can also confirm what @dchrist22 stated... this appears to be an issue introduced by my home-manager config.
A home-manager rollback resolved the issue on both affected systems, even though my core Plasma DE is declared in my system config. 

I also found that a home-manager switch was running a long build process involving qtdeclarative-6.8.2... I'm not sure what this is a dependency of in my HM config. It seems if I allow that build to complete and switch into the new HM config, I run into the Plasma issue, and have to roll back my HM config to resolve. 

That's as far as I've gotten for now!
