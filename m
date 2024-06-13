From: "heywoodlh" <heywoodlh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] create-dmg: init 1.2.2
Date: Thu, 13 Jun 2024 20:36:33 +0000
Message-ID: <319628.c2166719980@nixpkgs.nixlore.dev>
In-Reply-To: <319628@nixpkgs.nixlore.dev>
References: <319628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319628#issuecomment-2166719980
X-GitHub-Login: heywoodlh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, here's how I tested functionality (it seems to work as expected):
```
/tmp/test
❯ mkdir source_folder; echo stuff > source_folder/file.txt; echo other-stuff > source_folder/file2.txt

/tmp/test
❯ create-dmg \
        --volname "Application Installer" \
        --window-pos 200 120 \
        --window-size 800 400 \
        --icon-size 100 \
        --icon "Application.app" 200 190 \
        --hide-extension "Application.app" \
        --app-drop-link 600 185 \
        "test.dmg" \
        "source_folder/"
```
And the resulting Volume in Finder with the contents:

https://github.com/NixOS/nixpkgs/assets/18178614/740140c7-7e25-4502-96de-ea938bb7b847
