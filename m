From: "fidgetingbits" <fidgetingbits@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dbus broker errors "ignoring duplicate name"
Date: Thu, 18 Jun 2026 08:13:40 +0000
Message-ID: <303078.c4739569502@nixpkgs.nixlore.dev>
In-Reply-To: <303078@nixpkgs.nixlore.dev>
References: <303078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303078#issuecomment-4739569502
X-GitHub-Login: fidgetingbits
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ## Quick workaround (filtering)
> 
> {
>   systemd.services.dbus-broker.serviceConfig.LogFilterPatterns = [
>     "~Ignoring duplicate name '.*' in service file '.*'"
>   ];
> 
>   systemd.user.services.dbus-broker.serviceConfig.LogFilterPatterns = [
>     "~Ignoring duplicate name '.*' in service file '.*'"
>   ];
> }

Did you actually get that to work? I notice it's commented out in your public nix config, and didn't work for me (not sure why). According to the [this](https://github.com/systemd/systemd/issues/31113) `LogFilterPatterns` isn't supported by user services, so the second part definitely won't work iiuc.
