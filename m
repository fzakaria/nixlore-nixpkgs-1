From: "camillemndn" <camillemndn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefoxpwa: init at 2.11.1
Date: Tue, 06 Feb 2024 18:46:54 +0000
Message-ID: <263404.c1930553031@nixpkgs.nixlore.dev>
In-Reply-To: <263404@nixpkgs.nixlore.dev>
References: <263404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263404#issuecomment-1930553031
X-GitHub-Login: camillemndn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you want to automatically install the addon:
```
programs.firefox.policies = {
  ExtensionSettings."firefoxpwa@filips.si" = {
    installation_mode = "force_installed";
    install_url = "https://addons.mozilla.org/firefox/downloads/latest/pwas-for-firefox";
  };
};
```
(Though this solution has some drawbacks, it seems to want to install the addon inside each web app!)
