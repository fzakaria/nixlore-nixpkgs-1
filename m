From: "mannp" <mannp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nextcloud unhandled exception is thrown by nextcloud-setup.service relating to missing locales.
Date: Mon, 05 Aug 2024 14:10:38 +0000
Message-ID: <332025.c2269176303@nixpkgs.nixlore.dev>
In-Reply-To: <332025@nixpkgs.nixlore.dev>
References: <332025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332025#issuecomment-2269176303
X-GitHub-Login: mannp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for taking the time to come back to me; that resolved it.
```
    supportedLocales = lib.mkMerge [
      (lib.mkIf (config.networking.hostName == "nc-server") [ "en_GB.UTF-8/UTF-8" "en_US.UTF-8/UTF-8" ])
      (lib.mkIf (config.networking.hostName != "nc-server") [ "en_GB.UTF-8/UTF-8" ])
    ];
```
Hopefully my logic is correct :)
