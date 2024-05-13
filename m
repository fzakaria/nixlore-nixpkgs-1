From: "Sicheng-Pan" <Sicheng-Pan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE Connect cannot browse device in Plasma 6
Date: Mon, 13 May 2024 07:11:28 +0000
Message-ID: <311236.c2106816242@nixpkgs.nixlore.dev>
In-Reply-To: <311236@nixpkgs.nixlore.dev>
References: <311236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/311236#issuecomment-2106816242
X-GitHub-Login: Sicheng-Pan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Something like this in my `nixosConfiguration`:
```
# test.url = “github:K900/nixpkgs/kdeconnect-sshfs”;
nixpkgs.overlays = [ (final: prev: {
    kdePackages = prev.kdePackages // {
        inherit (test.legacyPackages.x86_64-linux.kdePackages) kdeconnect-kde;
    };
}) ]
```
And I use KDE Connect by enabling `programs.kdeconnect`.
