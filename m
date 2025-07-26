From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cosmic-greeter: add autologin support
Date: Sat, 26 Jul 2025 05:55:58 +0000
Message-ID: <395741.c3121337483@nixpkgs.nixlore.dev>
In-Reply-To: <395741@nixpkgs.nixlore.dev>
References: <395741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395741#issuecomment-3121337483
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apologies, I misinterpreted your question.

> Line 41 is hard coded to cosmic-session - is there any way to use autologin with Hyprland?

I thought that meant, "I'm using Hyprland and want to enable autologin _for COSMIC_" but I'm realizing that you mean "I want to use `cosmic-greeter` _for Hyprland_."

I'm not sure what the correct answer is given that I no longer use Hyprland but here's a _starting point_ for you:

```nix
services.greetd.settings.initial_session.command = lib.mkForce "${lib.getExe config.programs.hyprland.package}";
```
