From: "the-sun-will-rise-tomorrow" <the-sun-will-rise-tomorrow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Question: Multiple python versions collision
Date: Sat, 25 Apr 2026 22:21:01 +0000
Message-ID: <369997.c4320702732@nixpkgs.nixlore.dev>
In-Reply-To: <369997@nixpkgs.nixlore.dev>
References: <369997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369997#issuecomment-4320702732
X-GitHub-Login: the-sun-will-rise-tomorrow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can do this trivially in Debian/Ubuntu:

```console
$ sudo apt install python3.3
$ sudo apt install python3.8
$ sudo apt install python3.10
```

so NixOS is just parading an L here. Yes, you can do it with dev shells which is helpful in some specific situations, but it's not a direct analogy, especially for research work where you don't generally have clearly defined "projects" as a concept like in software development.

Anyway, here's the copy-pastable workaround:

```nix
      (pkgs.lib.meta.setPrio 99 pkgs.python311)
      (pkgs.lib.meta.setPrio 98 pkgs.python312)
      (pkgs.lib.meta.setPrio 97 pkgs.python313)
```

You can paste this in your HM config and it'll just work (though IMO the nixpkgs Python packages should just expose a package variant attr that only adds version-disambiguated paths).
