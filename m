From: "xinyifly" <xinyifly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NetworkManager keep 100% CPU usage after upgraded to 23.11
Date: Fri, 12 Apr 2024 13:06:07 +0000
Message-ID: <278005.c2051727124@nixpkgs.nixlore.dev>
In-Reply-To: <278005@nixpkgs.nixlore.dev>
References: <278005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/278005#issuecomment-2051727124
X-GitHub-Login: xinyifly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found that this config caused the issue:

```
{
  networking.networkmanager.extraConfig = ''
    [connectivity]
    uri=http://g.cn/generate_204
    response=
    interval=5
  '';
}
```
