From: "timhae" <timhae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python2.7-wheel
Date: Sun, 19 Nov 2023 12:08:55 +0000
Message-ID: <268297.c1817835498@nixpkgs.nixlore.dev>
In-Reply-To: <268297@nixpkgs.nixlore.dev>
References: <268297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/268297#issuecomment-1817835498
X-GitHub-Login: timhae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

you need to use resholve from master for the time being, I have this in my flake:
```
  modifications = final: prev: {
    # FIXME: remove after https://nixpk.gs/pr-tracker.html?pr=268138 and https://nixpk.gs/pr-tracker.html?pr=268027 are in unstable
    inherit (inputs.nixos-master.legacyPackages.${final.system}) resholve afew;
  };
```
