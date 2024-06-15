From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/phpfpm: Change phpOptions to structural options
Date: Sat, 15 Jun 2024 14:53:24 +0000
Message-ID: <318740.c2169841769@nixpkgs.nixlore.dev>
In-Reply-To: <318740@nixpkgs.nixlore.dev>
References: <318740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318740#issuecomment-2169841769
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Somehow the phpOptions attribute set doesn't get appended to the php.ini of the php-fpm pool.

I'm not sure what this function actually do:
```
  phpIni = poolOpts: pkgs.runCommand "php.ini" {
    inherit (poolOpts) phpPackage;
    phpOptions = toKeyValue cfg.phpOptions;
    preferLocalBuild = true;
    passAsFile = [ "phpOptions" ];
  } ''
    cat ${poolOpts.phpPackage}/etc/php.ini $phpOptionsPath > $out
  '';
```
I guess `php.ini` is a command that gets executed and returns a path to a `php.ini`-file? Where does `$phpOptionsPath` come from? Which function uses all these parameters `phpOptions`, `preferLocalBuild`, `phpPackage`, etc.?
