From: "ASHGOLDOFFICIAL" <ASHGOLDOFFICIAL@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emulationstation-de: 2.2.1 -> 3.0.2
Date: Thu, 16 May 2024 08:26:20 +0000
Message-ID: <299298.c2114458553@nixpkgs.nixlore.dev>
In-Reply-To: <299298@nixpkgs.nixlore.dev>
References: <299298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299298#issuecomment-2114458553
X-GitHub-Login: ASHGOLDOFFICIAL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I recently learned about `install` command by looking into other packages. I think it provides a neat way to install desktop files and icons because in one (relatively short) line of code we can create directories, copy files and set permissions. So I tried to use it with this package and this is what I've come up with (though I think some other options can be added). Check if you like it.
```
# Desktop file
install -Dm 644 ../es-app/assets/org.es_de.frontend.desktop -t $out/share/applications/ 

# Icon
install -Dm 644 ../es-app/assets/org.es_de.frontend.svg -t $out/share/icons/hicolor/scalable/apps/
```
