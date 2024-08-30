From: "motiejus" <motiejus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vanta-agent: init at 2.9.0
Date: Fri, 30 Aug 2024 11:09:16 +0000
Message-ID: <335132.c2320879768@nixpkgs.nixlore.dev>
In-Reply-To: <335132@nixpkgs.nixlore.dev>
References: <335132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335132#issuecomment-2320879768
X-GitHub-Login: motiejus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @matdibu . Sorry, I am not able to look at this in detail, it's the crazy time of the year.

I have had positive experiences with `TemporaryFileSystem` and `BindPaths` in previous similar cases. Pseudocode:
```
TemporaryFileSystem=/var/vanta:ro
BindPaths=/var/vanta/log:/var/log/vanta
BindPaths=/var/vanta/launcher:<...>
```
That way, you can make the service see whatever filesystem layout it wants, then bind to the correct directories on the host.

I won't have time to test it until at least mid-September, but will keep an eye on your comments and may be able to help.
