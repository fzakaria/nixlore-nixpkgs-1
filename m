From: "dantefromhell" <dantefromhell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stalwart-mail: 0.10.7 -> 0.11.1; stalwart-mail.webadmin: 0.1.20 -> 0.1.21
Date: Wed, 08 Jan 2025 21:54:30 +0000
Message-ID: <371532.c2578740202@nixpkgs.nixlore.dev>
In-Reply-To: <371532@nixpkgs.nixlore.dev>
References: <371532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371532#issuecomment-2578740202
X-GitHub-Login: dantefromhell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build fails for me with:
```
    Finished `release` profile [optimized] target(s) in 36m 07s
Executing cargoInstallPostBuildHook
Finished cargoInstallPostBuildHook
Finished cargoBuildHook
buildPhase completed in 36 minutes 10 seconds
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
Executing cargoInstallHook
cp: cannot stat 'resources/config/spamfilter': No such file or directory
```

The `resources/config/spamfilter` folder has been removed upstream as it got ported from sieve to rust, see https://github.com/stalwartlabs/mail-server/commits/main/resources/config
