From: "axelkar" <axelkar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glight: init at 0.9.2
Date: Sun, 08 Jun 2025 21:00:13 +0000
Message-ID: <410800.c2954273886@nixpkgs.nixlore.dev>
In-Reply-To: <410800@nixpkgs.nixlore.dev>
References: <410800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410800#issuecomment-2954273886
X-GitHub-Login: axelkar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That fixed the beatfinder errors. Can you release a new version so I can include a stable version into Nixpkgs?

I checked LDD for protobuf, and found 2 versions. I didn't notice this override for the ola package definition:

https://github.com/NixOS/nixpkgs/blob/e9a3f3ca88e78d1bd2a3c4bb949463e5e293c16e/pkgs/top-level/all-packages.nix#L3930-L3932

Side note: Is `olad` supposed to be terminated when glight shuts down?

And you should be able to test this PR by [installing Nix](https://nix.dev/install-nix) and running the following:
```console
$ nix --experimental-features 'nix-command flakes' run github:axelkar/nixpkgs/glight\#glight
```
