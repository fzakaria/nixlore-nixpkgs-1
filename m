From: "mattiasflodin" <mattiasflodin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vivaldi crashes on specific web pages
Date: Tue, 14 May 2024 20:05:56 +0000
Message-ID: <307424.c2111050472@nixpkgs.nixlore.dev>
In-Reply-To: <307424@nixpkgs.nixlore.dev>
References: <307424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/307424#issuecomment-2111050472
X-GitHub-Login: mattiasflodin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, after discussion in the Vivaldi forum and some emailing with the Vivaldi team, it turns out that this crash has long been fixed in newer Vivaldi versions. The Vivaldi team does not consider crash reports at all or fix security issues in versions that are older than 6 months.

The discussions have made me realize that the "stable" version of this package is actually an EOL version that can potentially have serious unfixed security vulnerabilities. I have installed the latest Vivaldi version via Flatpak instead and would recommend others do the same, until there's an actively maintained and aggressively up-to-date stable package.

[Instructions for Flatpak install on NixOS](https://flatpak.org/setup/NixOS)

Once Flatpak is set up, you can install with `flatpak install com.vivaldi.Vivaldi`. To keep the user profile from the NixOS package: 
```
cp -R "${XDG_CONFIG_HOME:$HOME/.config}/vivaldi" ~/.var/app/com.vivaldi.Vivaldi/config
```
