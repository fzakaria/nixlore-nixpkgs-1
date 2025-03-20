From: "suzana2314" <suzana2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/services.glance: "Server Stats" module is broken
Date: Thu, 20 Mar 2025 17:50:57 +0000
Message-ID: <391310.c2741243067@nixpkgs.nixlore.dev>
In-Reply-To: <391310@nixpkgs.nixlore.dev>
References: <391310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/391310#issuecomment-2741243067
X-GitHub-Login: suzana2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm wondering if just adding:
> 
> ReadOnlyPaths = [
>   "/proc/filesystems"
>   "/proc/stats"
> ];
> 
> in the systemd definition (`nixos/modules/services/web-apps/glance.nix`) would fix the issue. Do you mind testing if it does?

Hey, I tried using ReadOnlyPaths but got this error:
```
glance.service: Main process exited, code=exited, status=226/NAMESPACE
mar 20 17:42:36 byrgenwerth systemd[1]: glance.service: Failed with result 'exit-code'.
mar 20 17:42:37 byrgenwerth systemd[1]: Started Glance feed dashboard server.
mar 20 17:42:37 byrgenwerth (glance)[406679]: glance.service: Failed to set up mount namespacing: /proc/filesystems: No such file or directory
```

Then I tried a quick fix by using:
```
systemd.services.glance = {
  serviceConfig = {
    ProcSubset = lib.mkForce "all";
  };
};
```

Which fixed the issue, however I don't think it's the best choice for a fix, because it gives full access to `/proc` by the service
