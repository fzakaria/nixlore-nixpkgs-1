From: "lnc3l0t" <lnc3l0t@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radarr: 5.11.0.9244 -> 5.14.0.9383
Date: Mon, 28 Oct 2024 11:41:22 +0000
Message-ID: <351770.c2441349601@nixpkgs.nixlore.dev>
In-Reply-To: <351770@nixpkgs.nixlore.dev>
References: <351770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351770#issuecomment-2441349601
X-GitHub-Login: lnc3l0t
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested this.
```sh
> nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.58, NixOS, 24.11 (Vicuna), 24.11pre696981.18536bf04cd7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.9`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

I did as the bot suggested `nix-build -A radarr https://github.com/r-ryantm/nixpkgs/archive/100b42f1a53a536e16034da1b16b9a2738019866.tar.gz` which worked and then I ran the binary `sudo /nix/store/zv6nfza19s14k12mgihp22bhmm1i2zgs-radarr-5.14.0.9383/bin/Radarr -nobrowser -data='/var/lib/radarr/.config/Radarr/'` and opened Radarr in the browser:

it worked with the new version.

I noticed the bot mentions a failing test `passthru.tests`, I don't have GPU passthrough and I don't know how to test it.

I'm new to nixos and nixpkgs, but I read that [reviewing automatic pr from the bot may be helpful](https://discourse.nixos.org/t/how-to-help-with-the-r-ryantm-bot-pr/15292).

@edwtjo @purcell
