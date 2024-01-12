From: "SebastianStork" <SebastianStork@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: networking.wireless.environmentFile doesn't accept complicated paths
Date: Fri, 12 Jan 2024 12:03:11 +0000
Message-ID: <280360.c1888999157@nixpkgs.nixlore.dev>
In-Reply-To: <280360@nixpkgs.nixlore.dev>
References: <280360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/280360#issuecomment-1888999157
X-GitHub-Login: SebastianStork
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the help.

The reason why I want to have the wireless.env near my config is because I am planning to back up my wifi passwords in my nixos-config git repo using git crypt (I'm still working on that). I don't really care that my wifi passwords would be exposed to everyone with access to the computers.

The reason why I thought that the quotation marks in the documentation were incorrect was because `environmentFile = "./wireless.env";` gives this error: 
```
error: A definition for option `networking.wireless.environmentFile' is not of type `null or path'.
```
and the same without the quotation marks works fine.

I just tried `environmentFile = "/run/secrets/wireless.env";` and it works fine so maybe I will just use a different way of backing it up.
