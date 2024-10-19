From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/ntpd: cleanup; add tests
Date: Sat, 19 Oct 2024 20:40:46 +0000
Message-ID: <349633.c2424200796@nixpkgs.nixlore.dev>
In-Reply-To: <349633@nixpkgs.nixlore.dev>
References: <349633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349633#issuecomment-2424200796
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Changes LGTM.
> 
> Should we additionally run ntpd as a non-root user?

Unfortunately, that's not possible. For some reason, NTPd does not support running as a non-root user, but with the `-u ntp:ntp` flag(lines 34-35) will drop privilages as soon as possible. I've searched for patches that would disable the root check if appropriate capabilities are given to the service, but nothing I've done worked. Therefore, it can't be, at least for now. Since it does drop privilages quickly, there's less risk, but it would still be nice if this could be patched in the future.
