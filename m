From: "bittner" <bittner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ferdium: Autostarts even though not part of active system generation
Date: Sun, 27 Apr 2025 16:51:57 +0000
Message-ID: <402309.c2833545414@nixpkgs.nixlore.dev>
In-Reply-To: <402309@nixpkgs.nixlore.dev>
References: <402309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/402309#issuecomment-2833545414
X-GitHub-Login: bittner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good point. The autostart is configured on a user-basis. That file can easily be deleted.

```console
rm ~/.config/autostart/.ferdium-wrapped.desktop
```

The package, I figured, can be deleted via `nix-store --delete` once all running processes have been stopped, e.g.

```console
$ ps fax | grep "ferdiu[m]" | ... | xargs kill
$ nix-store --delete /nix/store/4ddg20bjnf9gf9pb7q92h8lhfgv528gi-ferdium-7.0.0
$ sudo nix-store --query --roots /nix/store/4ddg20bjnf9gf9pb7q92h8lhfgv528gi-ferdium-7.0.0
```
