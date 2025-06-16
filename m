From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hydra: avoid drawing in development dependencies from nix 2.29 on runtime
Date: Mon, 16 Jun 2025 11:03:13 +0000
Message-ID: <417078.c2976109777@nixpkgs.nixlore.dev>
In-Reply-To: <417078@nixpkgs.nixlore.dev>
References: <417078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417078#issuecomment-2976109777
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I solved this locally already like

```
substituteInPlace src/lib/Hydra.pm \
  --replace-fail "use Catalyst::Runtime '5.70'" "use Catalyst::Runtime 5.70"
```
but no idea if this is a proper fix or just silences the warning through some weird hack.
