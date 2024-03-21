From: "codeiimon" <codeiimon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Plasma-Browser-Integration Vivaldi not working
Date: Thu, 21 Mar 2024 01:50:14 +0000
Message-ID: <278111.c2011039681@nixpkgs.nixlore.dev>
In-Reply-To: <278111@nixpkgs.nixlore.dev>
References: <278111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/278111#issuecomment-2011039681
X-GitHub-Login: codeiimon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to solve this issue for Vivaldi by just adding this to my configuration file:
```
environment.etc."chromium/native-messaging-hosts/org.kde.plasma.browser_integration.json".source = "${pkgs.plasma-browser-integration}/etc/chromium/native-messaging-hosts/org.kde.plasma.browser_integration.json";
```

When 24.05 comes out, I think just using `programs.chromium.enablePlasmaBrowserIntegration` should just work
