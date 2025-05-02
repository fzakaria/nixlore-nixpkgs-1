From: "norpol" <norpol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: netdata: 2.4.0 upgrade broken
Date: Fri, 02 May 2025 17:08:44 +0000
Message-ID: <402135.c2847706846@nixpkgs.nixlore.dev>
In-Reply-To: <402135@nixpkgs.nixlore.dev>
References: <402135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/402135#issuecomment-2847706846
X-GitHub-Login: norpol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@hatch01 I was meaning to report that major version upgrade generally broke netdata and its use-cases. 

1. The UI on localhost isn't accessible any longer, I don't know why, I couldn't find any release note of netdata that indicates this functionality being deprecated
2. As a workaround, activating the cloud connection with the `claimTokenFile` is also broken
3. Using `systemctl edit --runtime netdata.service` temporarily adding the token there at least activates netdata cloud connectivity -> the UI on localhost won't resolve anything - but at least you get to explore the machines from within netdata cloud.
