From: "MisileLab" <MisileLab@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_galaxy-buds-client_4.5.4_=E2=86=92_5.1.0?=
Date: Sun, 28 Apr 2024 08:33:53 +0000
Message-ID: <306670.c2081391818@nixpkgs.nixlore.dev>
In-Reply-To: <306670@nixpkgs.nixlore.dev>
References: <306670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/306670#issuecomment-2081391818
X-GitHub-Login: MisileLab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I resolved that error adding simple line
```nix
  postPatch = ''
    substituteInPlace "GalaxyBudsClient/GalaxyBudsClient.csproj" \
      --replace-fail '<AvaloniaVersion>11.1.999-cibuild0045273-beta</AvaloniaVersion>' '<AvaloniaVersion>11.1.0-beta1</AvaloniaVersion>'
    substituteInPlace "GalaxyBudsClient/GalaxyBudsClient.csproj" \
      --replace-fail '<AvaloniaResource Include="i18n\*" />' ""
  '';
```
I think it added twice from original code
[line 68](https://github.com/timschneeb/GalaxyBudsClient/blob/03742b2902d50a7f13b00c1450cf47298f60fc67/GalaxyBudsClient/GalaxyBudsClient.csproj#L68) and [line 76~78](https://github.com/timschneeb/GalaxyBudsClient/blob/03742b2902d50a7f13b00c1450cf47298f60fc67/GalaxyBudsClient/GalaxyBudsClient.csproj#L76-L78)
and I faced error that similar with https://github.com/NixOS/nixpkgs/issues/306671
[error log](https://gist.github.com/MisileLab/2ab2e846af6dfa38d346dccd77bdd1bd)
It can fixes by add fontconfig to runtime deps
[I cant fix this error](https://gist.github.com/MisileLab/d05f2a0ea02c526eb7473a6aa030a81e)
