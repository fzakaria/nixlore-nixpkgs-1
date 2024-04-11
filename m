From: "kreutzi" <kreutzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dbus broker errors "ignoring duplicate name"
Date: Thu, 11 Apr 2024 09:43:30 +0000
Message-ID: <303078.c2049317066@nixpkgs.nixlore.dev>
In-Reply-To: <303078@nixpkgs.nixlore.dev>
References: <303078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303078#issuecomment-2049317066
X-GitHub-Login: kreutzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LDprg @Aleksanaa 
got some graphical bugs with kde randomly invalidating program executables then i investigated some more but pinpointed at kde 

found out two dbus services with the same exec but different names 

org.kde.kwalletd5
[D-BUS Service]
Name=org.kde.kwalletd5
Exec=/nix/store/18n78qdjgylsz65jv8dp250y6hjcvbp6-kwallet-6.0.0/bin/kwalletd6

org.kde.kwalletd6
[D-BUS Service]
Name=org.kde.kwalletd6
Exec=/nix/store/18n78qdjgylsz65jv8dp250y6hjcvbp6-kwallet-6.0.0/bin/kwalletd6

i would guess there are similar examples to this but should this cause the errors i am seeing ?
