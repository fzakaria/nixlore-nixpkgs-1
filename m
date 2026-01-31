From: "yaitskov" <yaitskov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: acl2
Date: Sat, 31 Jan 2026 08:38:55 +0000
Message-ID: <346392.c3827894389@nixpkgs.nixlore.dev>
In-Reply-To: <346392@nixpkgs.nixlore.dev>
References: <346392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346392#issuecomment-3827894389
X-GitHub-Login: yaitskov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks. Would you mind telling us about the details of failure you are faced? For full setting? Minimal setting? basic setting? as we discussed the above

I've got mixed results on different intel laptops (i5 and i9). Both run fresh nixos instances, nonetheless the results diverged. 
configuration.nix does not have anything fancy:
```nix
  users.users.don = {  packages = with pkgs; [    acl2     ];  };
```
Installation succeeded on the i5 machine, but my legion had a much harder time. It was overheating and repeatedly shutting down. To mitigate the thermal issues, I had to adjust  cgroups to throttle CPU usage down to roughly half of the available cores. The build process was able to complete after that, but with an abrupt failure - the list of certified books finished with the standard nixos error. 

At the moment, I don't have enough motivation  to restart the build on i9 machine, since I already have  a working ACL2 environment on another laptop and am focusing my attention on diving deeper into ACL2 itself. If I have a chance to return to the noisy i9 I would report the update. For reference, acl2-minimal installation succeeded on both machines.
