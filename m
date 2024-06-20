From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arkenfox-userjs: init at 126.1
Date: Thu, 20 Jun 2024 12:06:54 +0000
Message-ID: <319258.c2180510600@nixpkgs.nixlore.dev>
In-Reply-To: <319258@nixpkgs.nixlore.dev>
References: <319258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319258#issuecomment-2180510600
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```nix
programs.firefox.autoConfig = builtins.readFile "${pkgs.arkenfox-userjs}/user.cfg";
```

or

```nix
package = pkgs.firefox.overrides {
  extraPrefsFiles = [ "${pkgs.arkenfox-userjs}/user.cfg" ];
};
```

Maybe we can expose extraPrefsFiles as programs.firefox.autoConfigFiles for convience.
