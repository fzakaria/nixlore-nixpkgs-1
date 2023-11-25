From: "Atry" <Atry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] azure-agent: add dependencies for its extensions
Date: Sat, 25 Nov 2023 21:04:10 +0000
Message-ID: <266310.c1826419505@nixpkgs.nixlore.dev>
In-Reply-To: <266310@nixpkgs.nixlore.dev>
References: <266310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266310#issuecomment-1826419505
X-GitHub-Login: Atry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think `services.udev.packages = [ pkgs.waagent ];` does not take effect, because the `udev` rules in current `master` branch's `waagent` is under `$out/lib/python3.9/site-packages/etc/udev/rules.d`, while `services.udev.packages` expect the rules to be under `$out/etc/udev/rules.d`.

```
$ nix build nixpkgs#waagent && find result/ -name rules.d
result/lib/python3.9/site-packages/etc/udev/rules.d
```
