From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `hostnamectl hostname --static` should be allowed
Date: Mon, 13 Oct 2025 20:29:00 +0000
Message-ID: <285464.c3398961813@nixpkgs.nixlore.dev>
In-Reply-To: <285464@nixpkgs.nixlore.dev>
References: <285464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/285464#issuecomment-3398961813
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nah  come to think of it you probably should just set 

```
environment.etc."hostname".text = "${config.system.name}-??????";
```

Instead. And do hostname resolution exclusively through NSS in consumers 

A lot of modules rely on `networking.hostName` being a valid hostName.  Setting it to something that isn't a hostname won't work.


We could perhaps make a `networking.hostNameTemplate`  as a helper for this if we want
