From: "bath6" <bath6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: emulationstation-de
Date: Mon, 10 Feb 2025 02:48:06 +0000
Message-ID: <380330.c2646802203@nixpkgs.nixlore.dev>
In-Reply-To: <380330@nixpkgs.nixlore.dev>
References: <380330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380330#issuecomment-2646802203
X-GitHub-Login: bath6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the problem is caused by the libgit2 update. I was able to compile emulationstation by overlaying the stable version 

`  nixpkgs.overlays = [
    (self: super: {
      libgit2 = pkgs-stable.libgit2;
    })
  ];`
