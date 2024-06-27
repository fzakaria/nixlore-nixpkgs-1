From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rke2: change configPath to configFile
Date: Thu, 27 Jun 2024 17:16:51 +0000
Message-ID: <322884.r2146012576@nixpkgs.nixlore.dev>
In-Reply-To: <322884@nixpkgs.nixlore.dev>
References: <322884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322884#pullrequestreview-2146012576
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We have to add `mkRenamedOptionModule`, like
```nix
imports = [
  (mkRenamedOptionModule [ "services" "rke2" "configPath" ] [ "services" "rke2" "configFile" ])
];
```

Also the commit has to be reworded to `nixos/rke2: change configPath to configFile`.

I don't think this change is necessary, anyway. I can wait others to express their opinions.
