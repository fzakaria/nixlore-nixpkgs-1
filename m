From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SDDM does not inherit XKB layout
Date: Tue, 30 Apr 2024 21:53:56 +0000
Message-ID: <307882.c2087473406@nixpkgs.nixlore.dev>
In-Reply-To: <307882@nixpkgs.nixlore.dev>
References: <307882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/307882#issuecomment-2087473406
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You probably need to run the following to fix that:

```
sudo cp ~/.config/kwinoutputconfig.json /var/lib/sddm/.config/
sudo cp ~/.config/kcminputrc /var/lib/sddm/.config/
sudo chown sddm:sddm /var/lib/sddm/.config/kcminputrc
sudo chown sddm:sddm /var/lib/sddm/.config/kwinoutputconfig.json
```
