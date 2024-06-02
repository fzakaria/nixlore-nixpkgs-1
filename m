From: "mattchrist" <mattchrist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Freshrss does not do initial configuration automatically
Date: Sun, 02 Jun 2024 14:39:54 +0000
Message-ID: <316624.c2143882401@nixpkgs.nixlore.dev>
In-Reply-To: <316624@nixpkgs.nixlore.dev>
References: <316624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/316624#issuecomment-2143882401
X-GitHub-Login: mattchrist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jhakonen: Can you see if adding the following configuration fixes this for you?
```
    systemd.services.freshrss-config = {
      restartIfChanged = true;
      serviceConfig.RemainAfterExit = true;
    };
```
