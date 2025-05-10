From: "Neuro-NX" <Neuro-NX@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xnviewmp: seg fault crash when playing a video
Date: Sat, 10 May 2025 23:35:05 +0000
Message-ID: <406005.c2869218502@nixpkgs.nixlore.dev>
In-Reply-To: <406005@nixpkgs.nixlore.dev>
References: <406005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/406005#issuecomment-2869218502
X-GitHub-Login: Neuro-NX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got it working! Just add it to `extraPkgs`.

**Update:** Crash happens again, when trying to playback certain video extensions, '.wmv' and '.avi', but could be others too. It tried to look for `libvdpau`.

Once again, it works if the package is added.

```nix
{
  extraPkgs = pkgs: [
    pkgs.qt5.qtbase
    pkgs.libva
    pkgs.libvdpau
  ];
}
```
