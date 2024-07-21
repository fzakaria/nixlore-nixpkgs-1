From: "abysssol" <abysssol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/ollama: replace flawed sandboxing option
Date: Sun, 21 Jul 2024 01:22:44 +0000
Message-ID: <328713.rc1685576789@nixpkgs.nixlore.dev>
In-Reply-To: <328713.rc1685554310@nixpkgs.nixlore.dev>
References: <328713@nixpkgs.nixlore.dev> <328713.rc1685554310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328713#discussion_r1685576789
X-GitHub-Login: abysssol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/ollama.nix b/nixos/modules/services/misc/ollama.nix
> @@ -159,12 +165,16 @@ in
> [...]
> +        Group = cfg.group;
> +       }) // {
>          ExecStart = "${lib.getExe ollamaPackage} serve";
>          WorkingDirectory = cfg.home;
>          StateDirectory = [ "ollama" ];
> -        DynamicUser = cfg.sandbox;
> -        ReadWritePaths = cfg.writablePaths;
> +        ReadWritePaths = [ cfg.models ];

> Again, the ollama module is an outlier here.

That's fine, there's nothing wrong with being an outlier. Remember, before anything becomes a convention, it begins as just a few outliers, which eventually becomes common practice.

If you have genuine reasons why the options should be changed and removed, I'm listening. But I haven't heard much other than "It's not common practice", which isn't a very logical argument.

> There is always the direct way via `systemd.services.ollama.serviceConfig.ReadWritePaths` that works for every service out there.

Yes, but not every nix user knows about that. In fact, I used nix for over a year, maybe two, before I learned that services could be overridden like that. I don't think it's especially common knowledge among non-contributors, which are the vast majority of total nix users.

When I can, I prefer to make an interface that is as simple and convenient as possible while still allowing as many possibilities as are useful.
