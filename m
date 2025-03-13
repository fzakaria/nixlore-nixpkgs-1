From: "ppom0" <ppom0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/slskd: leaks watches, needs DOTNET_USE_POLLING_FILE_WATCHER
Date: Thu, 13 Mar 2025 17:52:44 +0000
Message-ID: <389397.c2722238765@nixpkgs.nixlore.dev>
In-Reply-To: <389397@nixpkgs.nixlore.dev>
References: <389397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/389397#issuecomment-2722238765
X-GitHub-Login: ppom0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This indeed fixes the issue:
```nix
systemd.services.slskd.serviceConfig.Environment = ["DOTNET_USE_POLLING_FILE_WATCHER=1"];
```

We can add it in the official NixOS module. @melvyn2, I read from the linked issue that you enabled this option on your server. Is there any counter-argument to adding it in our module in nixpkgs?

btw, thanks for tackling this issue, I just stupidly increased the `max_user_watches` kernel side after packaging and installing slskd, nearly 2 years ago ^^
I didn't look further
