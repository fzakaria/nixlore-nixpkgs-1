From: "JulienMalka" <JulienMalka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-boot: init boot counting
Date: Tue, 12 Dec 2023 09:51:05 +0000
Message-ID: <273062.c1851687398@nixpkgs.nixlore.dev>
In-Reply-To: <273062@nixpkgs.nixlore.dev>
References: <273062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273062#issuecomment-1851687398
X-GitHub-Login: JulienMalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks a lot for this! I'm very interested in this PR.
> 
> 
> 
> How does this work with specializations? My guess is that currently if an entry fail, it will boot to the next specialization by lexicographic order, since it will be between two "main" entries. I don't think this is what we want?

You are right in your guess. I don't think this is anything we can go around, boot counting is going to try the entries in the same order it will list them in the boot menu. The only way we can have the specialisations listed in a satisfactory order in the boot menu is accepting they will be tested between the main entries. The problem here is that our specialisation implementation is more a hack than a real `systemd-boot` feature. The real path forward should be to convince upstream to implement such a feature. 
In the case of boot counting, I'll clearly explain the behavior in the documentation. If you think the behavior is dangerous (more than just annoying), I can guard specialisation + boot-counting behind an option that the user have to activate to confirm they understood the behavior that boot-counting will have with specialisations.
