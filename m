From: "soopyc" <soopyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/anubis: init module
Date: Thu, 03 Apr 2025 00:53:41 +0000
Message-ID: <392018.c2774065505@nixpkgs.nixlore.dev>
In-Reply-To: <392018@nixpkgs.nixlore.dev>
References: <392018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392018#issuecomment-2774065505
X-GitHub-Login: soopyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the goal i was aiming for when designing the module was to maximize customizability (without adding arbitrary limitations) while keeping things "just work" by default.

createDefaultUser is needed because the default method of operation with this module is with unix sockets (that can be mostly automatically defined unlike tcp ports), and that requires a static user because of permissions.

for users that would like to use tcp sockets entirely, the option is available to not define a superfluous user and group.

allowing user/group to be null is partly due to my poor understanding of DynamicUser, since i'm unsure how it'll behave when multiple units have the same user and has DynamicUser enabled. plus, systemd allows not defining those and derives a name from the unit name, so why not.

i thought about automatically defining a user when the user and group name are left as the default "anubis" in any instance, but ultimately didn't because i believed it might come as surprising. i guess i have failed if this is more surprising :p
in hindsight, it probably wouldn't really matter. i'll rethink this approach.
