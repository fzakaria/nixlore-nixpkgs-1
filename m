From: "mogery" <mogery@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] daytona-bin: init at 0.9.0
Date: Sat, 16 Mar 2024 08:47:25 +0000
Message-ID: <293826.c2001915418@nixpkgs.nixlore.dev>
In-Reply-To: <293826@nixpkgs.nixlore.dev>
References: <293826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293826#issuecomment-2001915418
X-GitHub-Login: mogery
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Heads up to those using both `daytona` and `programs.ssh` in `home-manager`: you'll need to add:
```
programs.ssh.includes = [ "daytona_config" ];
```
otherwise you'll be getting errors about a read-only filesystem when Daytona tries to add itself to the config.
