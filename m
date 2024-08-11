From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chromium suddenly installed on system update
Date: Sun, 11 Aug 2024 23:16:23 +0000
Message-ID: <334008.c2282920879@nixpkgs.nixlore.dev>
In-Reply-To: <334008@nixpkgs.nixlore.dev>
References: <334008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/334008#issuecomment-2282920879
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's due to #333240 which means you have chromium enabled in your config. You can find which file sets it via
```
nix eval <config flake url>#nixosConfigurations.$(hostname).options.<optionName>.definitionsWithLocations
```
`(replace the <url> and <option> accordingly)`
