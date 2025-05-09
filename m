From: "spiage" <spiage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: NixOS
Date: Fri, 09 May 2025 17:07:58 +0000
Message-ID: <405651.c2867319489@nixpkgs.nixlore.dev>
In-Reply-To: <405651@nixpkgs.nixlore.dev>
References: <405651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/405651#issuecomment-2867319489
X-GitHub-Login: spiage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/404323
I think udevadm disliked this interface renaming rules:
(there is no errors if I comment this lines)
```
  # Физический интерфейс (enp14s0) → eth0
  # services.udev.extraRules = ''
  #   SUBSYSTEM=="net", ACTION=="add", 
  #   ATTR{address}=="74:56:3c:78:21:ad",  # MAC физического интерфейса
  #   NAME="eth0"
  #   SYMLINK+="enp14s0-physical"
    
  #   SUBSYSTEM=="net", ACTION=="add", 
  #   ATTR{address}=="00:15:5d:01:02:00",  # MAC Hyper-V интерфейса
  #   NAME="eth0"
  #   SYMLINK+="hv-eth0-virtual"
  # '';
```
