From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nixos-containers: inherit {base,extra}Modules
Date: Thu, 17 Oct 2024 23:01:24 +0000
Message-ID: <349163.c2420772599@nixpkgs.nixlore.dev>
In-Reply-To: <349163@nixpkgs.nixlore.dev>
References: <349163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349163#issuecomment-2420772599
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you really want to make NixOS containers decidedly less reproducible? This affects the "image" part of the container after all; not just runtime stuff.

I don't see how they're getting any less reproducible; baseModules and extraModules are an input to the containers just like to normal nixosConfigurations: you pin them and they're reproducible. The difference is, when you manage in one place a collection of N containers and they share some declarations, do you repeat `imports = [ a b c d ... z ]` N times, or do you inject them at a level above

> it must be opt-in and per container. Doing anything more implicit will be a problem for users

Ah yes sure, the `config.nixpkgs` argument was already convincing
